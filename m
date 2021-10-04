From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autosuspend: init at 4.0.0
Date: Mon, 04 Oct 2021 22:19:07 +0000
Message-ID: <140532.c933899442@nixpkgs.nixlore.dev>
In-Reply-To: <140532@nixpkgs.nixlore.dev>
References: <140532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140532#issuecomment-933899442
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140532` at e6d7824f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- autosuspend

  1 suggestion:

- warning: unused-argument

Unused argument: `python3`.
Near pkgs/os-specific/linux/autosuspend/default.nix:1:42:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, python3 }:
  |                                          ^
```
--------

Result of `nixpkgs-review pr 140532` at e6d7824f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- autosuspend

  1 suggestion:

- warning: unused-argument

Unused argument: `python3`.
Near pkgs/os-specific/linux/autosuspend/default.nix:1:42:
```
  |
1 | { lib, fetchFromGitHub, python3Packages, python3 }:
  |                                          ^
```
