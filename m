From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vendir: init at 0.17.0
Date: Sat, 27 Mar 2021 19:05:23 +0000
Message-ID: <117824.c808787757@nixpkgs.nixlore.dev>
In-Reply-To: <117824@nixpkgs.nixlore.dev>
References: <117824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117824#issuecomment-808787757
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117824` at f1256268 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- vendir

  1 suggestion:

- warning: unused-argument

Unused argument: `installShellFiles`.
Near pkgs/development/tools/vendir/default.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, installShellFiles }:
  |                                        ^
```
