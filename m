From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/klipper: Tweaks
Date: Mon, 19 Jul 2021 09:24:49 +0000
Message-ID: <130616.c882395155@nixpkgs.nixlore.dev>
In-Reply-To: <130616@nixpkgs.nixlore.dev>
References: <130616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130616#issuecomment-882395155
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130616` at f8658c81 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- klipper
- nixos-install-tools

  1 suggestion:

- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/servers/klipper/default.nix:8:3:
```
  |
8 |   name = "klipper";
  |   ^
```
Near pkgs/servers/klipper/default.nix:9:3:
```
  |
9 |   version = "unstable-2021-07-15";
  |   ^
```
--------

Result of `nixpkgs-review pr 130616` at 0c830788 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- klipper
- nixos-install-tools
