From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "maintainers/scripts/update.nix: Remove unicode from message"
Date: Thu, 13 Apr 2023 05:36:28 +0000
Message-ID: <225965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225965
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change broke updates in third party repos that do not want ugly arrows, while using Unicode arrows is [arguably fine](https://github.com/NixOS/nixpkgs/pull/224746#issuecomment-1497313628) in Nixpkgs.

Reverts NixOS/nixpkgs#224746

---
GitHub: https://github.com/NixOS/nixpkgs/pull/225965
base-commit: 5a93aa5fc8c9be0dbdb05d83549e27facd301d86
