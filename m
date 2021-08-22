From: "RealET" <RealET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing dependencies for qmk
Date: Sun, 22 Aug 2021 12:31:41 +0000
Message-ID: <134530.c903261860@nixpkgs.nixlore.dev>
In-Reply-To: <134530@nixpkgs.nixlore.dev>
References: <134530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134530#issuecomment-903261860
X-GitHub-Login: RealET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having a similar issue, though with some different missing dependencies.  I am not sure if I missed something in the installation process.

 [realet@RealET-laptop:~/qmk_firmware]$ qmk setup
Ψ Found qmk_firmware at /home/realet/qmk_firmware.
Ψ QMK Doctor is checking your environment.
Ψ QMK home: /home/realet/qmk_firmware
Ψ Detected Linux.
⚠ Missing or outdated udev rules for 'atmel-dfu' boards. Run 'sudo cp /home/realet/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'kiibohd' boards. Run 'sudo cp /home/realet/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'stm32' boards. Run 'sudo cp /home/realet/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'bootloadhid' boards. Run 'sudo cp /home/realet/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'usbasploader' boards. Run 'sudo cp /home/realet/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'massdrop' boards. Run 'sudo cp /home/realet/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'caterina' boards. Run 'sudo cp /home/realet/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
☒ Can't find arm-none-eabi-gcc in your path.
☒ Can't find avr-gcc in your path.
☒ Can't find avrdude in your path.
☒ Can't find dfu-programmer in your path.
☒ Can't find dfu-util in your path.
Would you like to install dependencies? [Y/n] y
<class 'FileNotFoundError'>
☒ [Errno 2] No such file or directory: 'util/qmk_install.sh'
Traceback (most recent call last):
  File "/nix/store/cha2xgvxchxjdkrwk42r01a4cz29n4im-python3.9-milc-1.4.2/lib/python3.9/site-packages/milc/milc.py", line 476, in __call__
    return self.__call__()
  File "/nix/store/cha2xgvxchxjdkrwk42r01a4cz29n4im-python3.9-milc-1.4.2/lib/python3.9/site-packages/milc/milc.py", line 479, in __call__
    return self._subcommand(self)
  File "/home/realet/qmk_firmware/lib/python/qmk/cli/doctor.py", line 96, in doctor
    cli.run(['util/qmk_install.sh', '-y'], stdin=DEVNULL, capture_output=False)
  File "/nix/store/cha2xgvxchxjdkrwk42r01a4cz29n4im-python3.9-milc-1.4.2/lib/python3.9/site-packages/milc/milc.py", line 154, in run
    return subprocess.run(command, **kwargs)
  File "/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/lib/python3.9/subprocess.py", line 505, in run
    with Popen(*popenargs, **kwargs) as process:
  File "/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/lib/python3.9/subprocess.py", line 951, in __init__
    self._execute_child(args, executable, preexec_fn, close_fds,
  File "/nix/store/yqjhkdarf7p74wcha7aypzsb751n7wl2-python3-3.9.5/lib/python3.9/subprocess.py", line 1821, in _execute_child
    raise child_exception_type(errno_num, err_msg, err_filename)
FileNotFoundError: [Errno 2] No such file or directory: 'util/qmk_install.sh'
