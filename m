From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lib.modules.doRename: Don't define warning, even as undefined, if not warning.
Date: Sat, 29 Oct 2022 11:58:58 +0000
Message-ID: <198450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198450
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes mkAliasOptionModule in systems with no warning option.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/198450
base-commit: 100e2c666c239de84808c603ffcc30fe1a928fe2
