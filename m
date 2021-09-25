From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flutter: 2.2.1 -> 2.5.1
Date: Sat, 25 Sep 2021 03:27:01 +0000
Message-ID: <139374.c927002977@nixpkgs.nixlore.dev>
In-Reply-To: <139374@nixpkgs.nixlore.dev>
References: <139374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139374#issuecomment-927002977
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139374` at 33a9163a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- flutter (flutterPackages.stable)
- hover

  2 suggestions:

- warning: unused-argument

Unused argument: `coreutils`.
Near pkgs/development/compilers/flutter/flutter.nix:11:3:
```
   |
11 | , coreutils
   |   ^
```
- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/compilers/flutter/flutter.nix:16:3:
```
   |
16 | , fetchurl
   |   ^
```
