extends CharacterBody2D

class_name Player

@export_group("Locomotion")
@export var SPEED =  200.0;
@export var JUMP_VELOCITY = -350;
@export var RUN_SPEED_DAMPING = 0.5;

var GRAVITY = ProjectSettings.get_setting("physics/2d/default_gravity")

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += GRAVITY * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if Input.is_action_just_released("jump") and velocity.y < 0:
		velocity *= 0.5


	var direction := Input.get_axis("left", "right")
	
	if direction:
		velocity.x = lerp(velocity.x, SPEED * direction, RUN_SPEED_DAMPING * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED * delta)

	move_and_slide()
