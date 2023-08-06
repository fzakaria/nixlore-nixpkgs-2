From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/nixosSystem: Remove deprecated arguments, deprecate pkgs argument, and add errors to specialArgs
Date: Sun, 06 Aug 2023 04:30:49 +0000
Message-ID: <247448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247448
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
passing `pkgs` to `specialArgs` and `lib.nixosSystem` is a common anti-pattern that new users fall into which causes unexpected behavior and complete ignorance to the `nixpkgs.` option set

Since [readOnlyPkgs](https://github.com/NixOS/nixpkgs/commit/e5db80ae487b59b4e9f950d68983ffb0575e26c6) has merged there's a easy immutable way to set `pkgs`

I think it's time to do away with alternative handling methods of `pkgs`

opinions are appreciated, thanks

---
GitHub: https://github.com/NixOS/nixpkgs/pull/247448
base-commit: 597f03076203d0441386033155deac40b64a2f5a
