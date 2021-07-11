From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-template: 0.1.0 -> 0.1.1
Date: Sun, 11 Jul 2021 23:41:40 +0000
Message-ID: <129976.c877879782@nixpkgs.nixlore.dev>
In-Reply-To: <129976@nixpkgs.nixlore.dev>
References: <129976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129976#issuecomment-877879782
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129976` at 33e98e51 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nix-template

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/tools/package-management/nix-template/default.nix:1:8:
```
  |
1 | { lib, stdenv, rustPlatform, fetchFromGitHub
  |        ^
```
