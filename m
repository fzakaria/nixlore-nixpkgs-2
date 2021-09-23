From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] tix: fix build on darwin
Date: Thu, 23 Sep 2021 10:24:15 +0000
Message-ID: <139114.c925685918@nixpkgs.nixlore.dev>
In-Reply-To: <139114@nixpkgs.nixlore.dev>
References: <139114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139114#issuecomment-925685918
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139114` at 56d9b433 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  13 packages marked as broken and skipped:

- cassandra_2_1
- cassandra_2_2
- hadoop
- hadoop_2_7
- hadoop_2_8
- hadoop_2_9
- impressive
- linuxKernel.packages.hardkernel_4_14.virtualbox
- linuxPackages_hardkernel_latest.virtualbox
- odpdown
- pig
- scribus
- unifi-video

  1908 packages skipped due to time constraints:

- DisnixWebService
- OVMF
- OVMF-CSM
- OVMF-secureBoot
- R
- abcl
- adafruit-ampy
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- ...

  8 packages built successfully:

- pythonFull (python2Full)
- python36Full
- python37Full
- python38Full
- python38Packages.tkinter
- python3Full (python39Full)
- python39Packages.tkinter
- tix

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/tix/default.nix:17:3:
```
   |
17 |   (fetchpatch {
   |   ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/development/libraries/tix/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
