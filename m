From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 3.96 -> 4.0.1
Date: Tue, 22 Nov 2022 22:32:37 +0000
Message-ID: <202254.c1324325438@nixpkgs.nixlore.dev>
In-Reply-To: <202254@nixpkgs.nixlore.dev>
References: <202254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202254#issuecomment-1324325438
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> teensyduino

Looks like at least for this package `upx` produces something undecompressable, can you have a  look?

```
BUILD SUCCESSFUL
Total time: 24 seconds
buildPhase completed in 35 seconds
@nix { "action": "setPhase", "phase": "glibPreInstallPhase" }
glibPreInstallPhase
@nix { "action": "setPhase", "phase": "installPhase" }
installing
                       Ultimate Packer for eXecutables
                          Copyright (C) 1996 - 2022
UPX 4.0.1       Markus Oberhumer, Laszlo Molnar & John Reiser   Nov 16th 2022

        File size         Ratio      Format      Name
   --------------------   ------   -----------   -----------
upx: ./TeensyduinoInstall.linux64: Exception: compressed data violation

Unpacked 1 file: 0 ok, 1 error.
```
