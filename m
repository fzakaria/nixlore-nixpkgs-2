From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i3wsr: init at 1.3.1
Date: Tue, 23 Mar 2021 18:44:56 +0000
Message-ID: <117377.c805144442@nixpkgs.nixlore.dev>
In-Reply-To: <117377@nixpkgs.nixlore.dev>
References: <117377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117377#issuecomment-805144442
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117377` at c362a3b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- i3wsr
- swaywsr

  2 suggestions:

- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/window-managers/i3/wsr.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, libxcb, python3 }:
  |        ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/applications/window-managers/sway/wsr.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, libxcb, python3 }:
  |        ^
```
