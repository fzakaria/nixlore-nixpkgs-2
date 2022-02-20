From: "mogorman" <mogorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome v2022.1.4 fails to compile esp32 firmware
Date: Sun, 20 Feb 2022 23:41:51 +0000
Message-ID: <161114.c1046347941@nixpkgs.nixlore.dev>
In-Reply-To: <161114@nixpkgs.nixlore.dev>
References: <161114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161114#issuecomment-1046347941
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Retrieving maximum program size .pioenvs/fireplace/firmware.elf
Checking size .pioenvs/fireplace/firmware.elf
Advanced Memory Usage is available via "PlatformIO Home > Project Inspect"
RAM:   [=         ]  12.8% (used 41788 bytes from 327680 bytes)
Flash: [=====     ]  51.2% (used 938746 bytes from 1835008 bytes)
Building .pioenvs/fireplace/firmware.bin
esptool.py v3.1
Merged 1 ELF section
esp32_create_combined_bin([".pioenvs/fireplace/firmware.bin"], [".pioenvs/fireplace/firmware.elf"])
*** [.pioenvs/fireplace/firmware.bin] esptool: No such file or directory
========================== [FAILED] Took 7.91 seconds ==========================
```
files exist. My guess would be that the dir its being run from somehow isnt the `esphome/.esphome/build/fireplace/` dir
