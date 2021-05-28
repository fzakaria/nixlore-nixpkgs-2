From: "wiltaylor" <wiltaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cmake assumes /bin/sh to be present when checking for working C compiler
Date: Fri, 28 May 2021 12:36:35 +0000
Message-ID: <124734.c850388063@nixpkgs.nixlore.dev>
In-Reply-To: <124734@nixpkgs.nixlore.dev>
References: <124734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124734#issuecomment-850388063
X-GitHub-Login: wiltaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am getting something similar with xorg font packages:
- xorg.fontbhlucidatypewriter75dpi
- xorg.fontbhlucidatypewriter100dpi

```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/w1hzp0nsyskhgzbipx3l8r3ncxg6dkpb-font-bh-lucidatypewriter-100dpi-1.0.3.tar.bz2
source root is font-bh-lucidatypewriter-100dpi-1.0.3
setting SOURCE_DATE_EPOCH to timestamp 1289851816 of file font-bh-lucidatypewriter-100dpi-1.0.3/INSTALL
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --disable-dependency-tracking --prefix=/nix/store/j12wlka8vvl4f60ilvzly23scq6qpxa7-font-bh-lucidatypewriter>
/nix/store/qg8qhrxiab3r87xmaxbq565g1g8bnl57-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or direc>
```
