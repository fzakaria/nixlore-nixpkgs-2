From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos-option: remove if `nix.package` is unstable
Date: Tue, 29 Jun 2021 17:26:03 +0000
Message-ID: <128643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128643
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This was done in a0a61c3e34873d02034cb804975ad2981328b5b4, but users typically install `nixUnstable` via `nix.package`, not by overlaying `pkgs.nix` directly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/128643
base-commit: 34d960aecb709028f2d843b22b04c79935204f42
