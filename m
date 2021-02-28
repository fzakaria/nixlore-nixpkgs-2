From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bee: 0.5.0 -> 0.5.1
Date: Sun, 28 Feb 2021 08:48:29 +0000
Message-ID: <114625.c787418270@nixpkgs.nixlore.dev>
In-Reply-To: <114625@nixpkgs.nixlore.dev>
References: <114625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114625#issuecomment-787418270
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114625` at 58fd3ff7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- bee-unstable <https://gist.github.com/d12dc735384770da912b0ec55e6baa7e>

  1 package built:

- bee <https://gist.github.com/7148e80eeed930d6a97c9c29d2c50398>

  1 suggestion:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/networking/bee/bee.nix:1:24:
```
  |
1 | { version ? "release", stdenv, lib, fetchFromGitHub, buildGoModule, coreutils }:
  |                        ^
```
