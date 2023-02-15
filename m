From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/unbound: make stateDir writable
Date: Wed, 15 Feb 2023 17:16:19 +0000
Message-ID: <216504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216504
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was dropped from ReadWritePaths in https://github.com/NixOS/nixpkgs/commit/aadc07618aff8106f888c67383fb32e471dd817e under the assumption that systemd takes care of it, but that's only true if the default `/var/lib/unbound` path is used. cc @andir

Fixes https://github.com/NixOS/nixpkgs/issues/216500

---
GitHub: https://github.com/NixOS/nixpkgs/pull/216504
base-commit: 28319deb5ab05458d9cd5c7d99e1a24ec2e8fc4b
