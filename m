From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] qemu: add patches for CVE-2022-4172 & CVE-2022-4144
Date: Sat, 17 Dec 2022 18:26:40 +0000
Message-ID: <206544.c1356369029@nixpkgs.nixlore.dev>
In-Reply-To: <206544@nixpkgs.nixlore.dev>
References: <206544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206544#issuecomment-1356369029
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up:

```
error: build of '/nix/store/bc2r9j263m985zxprha75z03jix823ci-virtualbox-6.1.40.drv' on 'ssh://dc1-playground-builder' failed: builder for '/nix/store/bc2r9j263m985zxprha75z03jix823ci-virtualbox-6.1.40.drv' failed with exit code 1;
       last 10 log lines:
       > patching file src/VBox/Devices/Audio/DrvHostAudioPulseAudioStubs.cpp
       > patch unexpectedly ends in middle of line
       > Hunk #1 succeeded at 332 with fuzz 1.
       > configuring
       > Checking for environment: Determined build machine: linux.amd64, target machine: linux.amd64, OK.
       > Checking for kBuild: found, OK.
       > Checking for gcc: found version 11.3.0, OK.
       > Checking for Open Watcom:
       >   ** /nix/store/8j3gf0hzmg7wfbnv150ffd48n23pvk0v-open-watcom-bin-1.9/binl/wlink does not exist or is not a regular file.!
       > Check /build/VirtualBox-6.1.40/configure.log for details
       For full logs, run 'nix log /nix/store/bc2r9j263m985zxprha75z03jix823ci-virtualbox-6.1.40.drv'.
error: builder for '/nix/store/bc2r9j263m985zxprha75z03jix823ci-virtualbox-6.1.40.drv' failed with exit code 1;
       last 10 log lines:
       > patching file src/VBox/Devices/Audio/DrvHostAudioPulseAudioStubs.cpp
       > patch unexpectedly ends in middle of line
       > Hunk #1 succeeded at 332 with fuzz 1.
       > configuring
       > Checking for environment: Determined build machine: linux.amd64, target machine: linux.amd64, OK.
       > Checking for kBuild: found, OK.
       > Checking for gcc: found version 11.3.0, OK.
       > Checking for Open Watcom:
       >   ** /nix/store/8j3gf0hzmg7wfbnv150ffd48n23pvk0v-open-watcom-bin-1.9/binl/wlink does not exist or is not a regular file.!
       > Check /build/VirtualBox-6.1.40/configure.log for details
       For full logs, run 'nix log /nix/store/bc2r9j263m985zxprha75z03jix823ci-virtualbox-6.1.40.drv'.
```
