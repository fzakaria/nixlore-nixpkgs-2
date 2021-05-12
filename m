From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.dependency-injector: 4.31.1 -> 4.32.2
Date: Wed, 12 May 2021 14:42:25 +0000
Message-ID: <122734.c839829532@nixpkgs.nixlore.dev>
In-Reply-To: <122734@nixpkgs.nixlore.dev>
References: <122734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122734#issuecomment-839829532
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122734` at 478fc269 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- python38Packages.dependency-injector
- python38Packages.fpyutils
- python38Packages.md-toc
- python38Packages.mdformat
- python38Packages.mypy-boto3-builder
- python38Packages.mypy-boto3-s3
- python39Packages.dependency-injector
- python39Packages.fpyutils
- python39Packages.md-toc
- python39Packages.mdformat
- python39Packages.mypy-boto3-builder
- python39Packages.mypy-boto3-s3

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/dependency-injector/default.nix:14:3:
```
   |
14 | , pythonOlder
   |   ^
```
--------

Result of `nixpkgs-review pr 122734` at 478fc269 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- python38Packages.dependency-injector
- python38Packages.fpyutils
- python38Packages.md-toc
- python38Packages.mdformat
- python38Packages.mypy-boto3-builder
- python38Packages.mypy-boto3-s3
- python39Packages.dependency-injector
- python39Packages.fpyutils
- python39Packages.md-toc
- python39Packages.mdformat
- python39Packages.mypy-boto3-builder
- python39Packages.mypy-boto3-s3

  1 suggestion:

- warning: unused-argument

Unused argument: `pythonOlder`.
Near pkgs/development/python-modules/dependency-injector/default.nix:14:3:
```
   |
14 | , pythonOlder
   |   ^
```
