From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whipper: fix
Date: Fri, 28 May 2021 12:16:38 +0000
Message-ID: <124747.c850377122@nixpkgs.nixlore.dev>
In-Reply-To: <124747@nixpkgs.nixlore.dev>
References: <124747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124747#issuecomment-850377122
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124747` at fcbeecfc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- whipper

  1 suggestion:

- warning: unused-argument

Unused argument: `util-linux`.
Near pkgs/applications/audio/whipper/default.nix:9:3:
```
  |
9 | , util-linux
  |   ^
```
--------

Result of `nixpkgs-review pr 124747` at df7eecce run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- whipper
