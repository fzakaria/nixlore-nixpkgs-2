From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macchina: init at 0.6.9
Date: Sat, 17 Apr 2021 18:21:26 +0000
Message-ID: <119736.c821865796@nixpkgs.nixlore.dev>
In-Reply-To: <119736@nixpkgs.nixlore.dev>
References: <119736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119736#issuecomment-821865796
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119736` at 1e99a15d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- macchina

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/misc/macchina/default.nix:1:8:
```
  |
1 | { lib, stdenv, rustPlatform, fetchFromGitHub, installShellFiles }:
  |        ^
```
--------

Result of `nixpkgs-review pr 119736` at 1e99a15d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- macchina

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/misc/macchina/default.nix:1:8:
```
  |
1 | { lib, stdenv, rustPlatform, fetchFromGitHub, installShellFiles }:
  |        ^
```
