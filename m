From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Update default.nix
Date: Thu, 17 Aug 2023 02:37:52 +0000
Message-ID: <249664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249664
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix default for options.services.vaultwarden.config

## Description of changes

Default for vaultwarden.config was wrong. It had an extra nested config attrset.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/249664
base-commit: 698e5d9ceab1c673efc2b7eee06e3a375dce8477
