From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing dependencies for qmk
Date: Tue, 17 Aug 2021 20:15:00 +0000
Message-ID: <134530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134530
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
qmk requires several tools for compiling. These should be added as a dependency: 

```[I] moritz@moxps ~/P/qmk_firmware (master) [SIGINT]> qmk  setup
Ψ Found qmk_firmware at /home/moritz/Projects/qmk_firmware.
Ψ QMK Doctor is checking your environment.
Ψ Detected Linux.
⚠ Missing or outdated udev rules for 'kiibohd' boards. Run 'sudo cp /home/moritz/Projects/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'stm32' boards. Run 'sudo cp /home/moritz/Projects/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'bootloadhid' boards. Run 'sudo cp /home/moritz/Projects/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'usbasploader' boards. Run 'sudo cp /home/moritz/Projects/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Missing or outdated udev rules for 'massdrop' boards. Run 'sudo cp /home/moritz/Projects/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
⚠ Detected ModemManager without the necessary udev rules. Please either disable it or set the appropriate udev rules if you are using a Pro Micro.
⚠ Missing or outdated udev rules for 'caterina' boards. Run 'sudo cp /home/moritz/Projects/qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/'.
Ψ QMK home: /home/moritz/Projects/qmk_firmware
☒ Can't find arm-none-eabi-gcc in your path.
☒ Can't find avr-gcc in your path.
☒ Can't find avrdude in your path.
☒ Can't run `bin/qmk --version`
☒ Can't find dfu-programmer in your path.
☒ Can't find dfu-util in your path.
```


### Steps To Reproduce
Steps to reproduce the behavior:
1. Install qmk
2. Try to compile anything with qmk

### Expected behavior
The required tools are available

### Notify maintainers
@bhipple is there a specific reason that you did not include the dependencies?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/134530
