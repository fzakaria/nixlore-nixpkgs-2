From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/strings: add `concatLines`
Date: Sat, 10 Dec 2022 21:37:48 +0000
Message-ID: <205557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205557
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like `unlines` from Haskell.

The aim is to replace the `concatStringsSep "\n"` pattern for generated files, which doesn't add a final newline.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/205557
base-commit: 1dba7adaf38be385effb1fdc9d7001dd4c455cfa
