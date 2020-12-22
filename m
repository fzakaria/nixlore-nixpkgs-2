From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine (with mingw support)
Date: Tue, 22 Dec 2020 03:58:59 +0000
Message-ID: <103102.c749324609@nixpkgs.nixlore.dev>
In-Reply-To: <103102@nixpkgs.nixlore.dev>
References: <103102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103102#issuecomment-749324609
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't seem to be able to overwrite `wineWowPackages.staging` to enable `mingwSupport`. It does work for `wineWowPackages.full` though. It complains about a missing hexdump dependency and a patch that it is unable to apply.

```
patching script interpreter paths in gitapply.sh
gitapply.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/4l7wsi6h6283194r6fqy1731qxlagq62-bash-4.4-p23/bin/bash"
Applying /build/wine-5.22/patches/Compiler_Warnings/0001-windowscodecs-Avoid-implicit-cast-of-interface-point.patch
Missing dependency: hexdump - please install this program and try again.
ERROR: Failed to apply patch, aborting!
builder for '/nix/store/imwnnnbdvp0p297984fj9n15yljb3r3c-wine-wow-5.22-staging.drv' failed with exit code 1
```
