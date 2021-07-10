From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: 0.34.0 -> 0.35.0
Date: Sat, 10 Jul 2021 20:56:30 +0000
Message-ID: <129840.c877703229@nixpkgs.nixlore.dev>
In-Reply-To: <129840@nixpkgs.nixlore.dev>
References: <129840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129840#issuecomment-877703229
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129840` at b06b59fd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- cargo-make

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchurl`.
Near pkgs/development/tools/rust/cargo-make/default.nix:3:3:
```
  |
3 | , fetchurl
  |   ^
```
- warning: unused-argument

Unused argument: `runCommand`.
Near pkgs/development/tools/rust/cargo-make/default.nix:4:3:
```
  |
4 | , runCommand
  |   ^
```
