From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: 1.17.2 -> 1.18.0
Date: Wed, 19 May 2021 09:28:08 +0000
Message-ID: <123604.r662968435@nixpkgs.nixlore.dev>
In-Reply-To: <123604@nixpkgs.nixlore.dev>
References: <123604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123604#pullrequestreview-662968435
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/123604#issuecomment-843908302)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-123604]$ esphome /home/fabaff/esphome-test.yaml version
Version: 1.18.0
...ew/pr-123604]$ esphome /home/fabaff/esphome-test.yaml run
INFO Reading configuration /home/fabaff/esphome-test.yaml...
[...]
Archiving .pioenvs/test/libFrameworkArduino.a
Indexing .pioenvs/test/libFrameworkArduino.a
Linking .pioenvs/test/firmware.elf
Building .pioenvs/test/firmware.bin
Retrieving maximum program size .pioenvs/test/firmware.elf
Checking size .pioenvs/test/firmware.elf
Advanced Memory Usage is available via "PlatformIO Home > Project Inspect"
RAM:   [=         ]  12.9% (used 42184 bytes from 327680 bytes)
Flash: [=====     ]  49.0% (used 899286 bytes from 1835008 bytes)
esptool.py v3.0
================================================================================================================================================ [SUCCESS] Took 17.31 seconds =====================================
[...]           
```

Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
