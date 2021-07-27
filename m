From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature request: Run nix-index after building packages
Date: Tue, 27 Jul 2021 03:35:42 +0000
Message-ID: <131641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131641
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It would be great to be able to easily set up `nix-index` to run automatically, but only when needed. (`nix-index` doesn't seem to detect unchanged packages, so running it in a cron job would be wasteful.) That is, something like a `services.nix-index.on-build` flag which would run after each `nixos-rebuild`. Is this possible? Or is there some other service I should be using instead?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/131641
