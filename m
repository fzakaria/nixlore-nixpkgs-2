From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] live555: 2019.11.22 -> 2022.01.21
Date: Thu, 20 Jan 2022 22:17:16 +0000
Message-ID: <155725.c1017975469@nixpkgs.nixlore.dev>
In-Reply-To: <155725@nixpkgs.nixlore.dev>
References: <155725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155725#issuecomment-1017975469
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
configuring
cat: config.macosx: No such file or directory
cat: config.macosx: No such file or directory
cat: config.macosx: No such file or directory
cat: config.macosx: No such file or directory
cat: config.macosx: No such file or directory
cat: config.macosx: No such file or directory
cat: config.macosx: No such file or directory
cat: config.macosx: No such file or directory
cat: config.macosx: No such file or directory
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 -l8 SHELL=/nix/store/b0q4wjdw6xwhfsqy8ab106cmhn5xrr8p-bash-5.1-p12/bin/bash
cd liveMedia ; make
make[1]: Entering directory '/private/tmp/nix-build-live555-2022.01.17.drv-0/live/liveMedia'
make[1]: *** No rule to make target 'Media.', needed by 'libliveMedia.'.  Stop.
make[1]: Leaving directory '/private/tmp/nix-build-live555-2022.01.17.drv-0/live/liveMedia'
make: *** [Makefile:18: all] Error 2
```
