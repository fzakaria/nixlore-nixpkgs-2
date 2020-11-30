From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyserial: 3.4 -> 3.5
Date: Mon, 30 Nov 2020 21:34:21 +0000
Message-ID: <105483.r541312913@nixpkgs.nixlore.dev>
In-Reply-To: <105483@nixpkgs.nixlore.dev>
References: <105483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105483#pullrequestreview-541312913
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/105483
15 packages failed to build:
python37Packages.alarmdecoder python37Packages.pyftdi python37Packages.zigpy-znp python38Packages.alarmdecoder python38Packages.pyftdi python38Packages.zigpy-znp python39Packages.alarmdecoder python39Packages.bellows python39Packages.pyftdi python39Packages.solo-python python39Packages.zigpy-cc python39Packages.zigpy-deconz python39Packages.zigpy-xbee python39Packages.zigpy-zigate python39Packages.zigpy-znp

84 packages built:
adafruit-ampy chirp cura curaByDagoma curaLulzbot cura_stable esphome esptool grabserial inkcut inkscape-extensions.inkcut ino klipper mavproxy mpfshell nanovna-saver nrfutil octoprint platformio plover.dev plover.stable printrun pwntools python37Packages.bellows python37Packages.bme680 python37Packages.can python37Packages.canopen python37Packages.digi-xbee python37Packages.facedancer python37Packages.homeassistant-pyozw python37Packages.junos-eznc python37Packages.pwntools python37Packages.py3status python37Packages.pyserial python37Packages.pyserial-asyncio python37Packages.pyspinel python37Packages.python_openzwave python37Packages.pyuavcan python37Packages.smbus-cffi python37Packages.solo-python python37Packages.stm32loader python37Packages.zigpy-deconz python38Packages.bellows python38Packages.bme680 python38Packages.can python38Packages.canopen python38Packages.digi-xbee python38Packages.facedancer python38Packages.homeassistant-pyozw python38Packages.junos-eznc python38Packages.py3status python38Packages.pyserial python38Packages.pyserial-asyncio python38Packages.pyspinel python38Packages.python_openzwave python38Packages.pyuavcan python38Packages.smbus-cffi python38Packages.solo-python stm32loader python38Packages.zigpy-cc python38Packages.zigpy-deconz python38Packages.zigpy-xbee python38Packages.zigpy-zigate python39Packages.bme680 python39Packages.can python39Packages.canopen python39Packages.digi-xbee python39Packages.facedancer python39Packages.homeassistant-pyozw python39Packages.junos-eznc python39Packages.pwntools python39Packages.py3status python39Packages.pyserial python39Packages.pyserial-asyncio python39Packages.pyspinel python39Packages.python_openzwave python39Packages.pyuavcan python39Packages.smbus-cffi python39Packages.stm32loader rshell sumorobot-manager thonny tinyprog tockloader
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
