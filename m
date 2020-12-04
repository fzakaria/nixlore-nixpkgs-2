From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Fri, 04 Dec 2020 16:45:46 +0000
Message-ID: <95226.c738888450@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-738888450
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, where does the game look for the assets?

Edit:

```
$ head -n 2 result-2/bin/veloren-voxygen
#! /nix/store/516z50fm1jbpcl32qnzy7kynrh0vl22w-bash-4.4-p23/bin/bash -e
export VELOREN_ASSETS='/nix/store/xwdgn945fjikr5d8hicz1wpn8l3l8w1h-makeAssetsDir'

$ ls -lA /nix/store/xwdgn945fjikr5d8hicz1wpn8l3l8w1h-makeAssetsDir/assets/voxygen/audio/ambient/
total 4
-r--r--r-- 1 root root 131  1 jan  1970 wind.ogg

$ ls /nix/store/gq5lyzlkjpwlr3q6dhsyk5dwizbilnwn-veloren-e7eb51c/assets/voxygen/texture/
total 8
-r--r--r-- 1 root root 129  1 jan  1970 noise.png
-r--r--r-- 1 root root 130  1 jan  1970 waves.png
```
