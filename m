From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/gnome: enable platform integration for Qt
Date: Sun, 29 Aug 2021 03:22:47 +0000
Message-ID: <136071.c907722499@nixpkgs.nixlore.dev>
In-Reply-To: <136071@nixpkgs.nixlore.dev>
References: <136071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136071#issuecomment-907722499
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136071` at 88289998 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- qgnomeplatform

--------

Result of `nixpkgs-review pr 136071` at 88289998 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- nixos-install-tools
- qgnomeplatform

  1 suggestion:

- warning: unused-argument

Unused argument: `pantheon`.
Near pkgs/development/libraries/qgnomeplatform/default.nix:11:3:
```
   |
11 | , pantheon
   |   ^
```
