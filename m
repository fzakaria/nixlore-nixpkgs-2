From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chart-testing: init at 3.4.0
Date: Fri, 06 Aug 2021 15:11:53 +0000
Message-ID: <132904.c894328105@nixpkgs.nixlore.dev>
In-Reply-To: <132904@nixpkgs.nixlore.dev>
References: <132904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132904#issuecomment-894328105
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132904` at 638ec107 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- chart-testing

  1 suggestion:

- warning: unused-argument

Unused argument: `installShellFiles`.
Near pkgs/applications/networking/cluster/helm/chart-testing.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, installShellFiles }:
  |                                        ^
```
--------

Result of `nixpkgs-review pr 132904` at 638ec107 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- chart-testing

  1 suggestion:

- warning: unused-argument

Unused argument: `installShellFiles`.
Near pkgs/applications/networking/cluster/helm/chart-testing.nix:1:40:
```
  |
1 | { lib, buildGoModule, fetchFromGitHub, installShellFiles }:
  |                                        ^
```
