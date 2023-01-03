From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/activation-script: add option to diff system on user activation
Date: Tue, 03 Jan 2023 17:39:07 +0000
Message-ID: <208902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208902
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Got the idea from https://discourse.nixos.org/t/nvd-simple-nix-nixos-version-diff-tool/12397/37 and added the nix diff-closure command as an option to always show what changed between the new activated system and the one that was activated before.

###### Things done

Tested this on my system but my system is special and verfriemelt.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/208902
base-commit: e076aed2b70bb8f3db163feb4039b5b9743ff901
