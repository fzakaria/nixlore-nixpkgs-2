From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] innernet: 1.1.0 -> 1.2.0
Date: Mon, 26 Apr 2021 02:38:50 +0000
Message-ID: <120686.c826462334@nixpkgs.nixlore.dev>
In-Reply-To: <120686@nixpkgs.nixlore.dev>
References: <120686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120686#issuecomment-826462334
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120686` at c62b3e0d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- innernet

  1 suggestion:

- warning: unused-argument

Unused argument: `linuxHeaders`.
Near pkgs/tools/networking/innernet/default.nix:1:61:
```
  |
1 | { lib, stdenv, rustPlatform, fetchFromGitHub, llvmPackages, linuxHeaders, sqlite, Security }:
  |                                                             ^
```
--------

Result of `nixpkgs-review pr 120686` at c62b3e0d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- innernet
