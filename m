From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskell.package-list: dont report broken packages to Hackage
Date: Sat, 15 Jul 2023 07:18:41 +0000
Message-ID: <243601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243601
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Claiming that a hackage package is available in nixpkgs when we
explicitly mark it as broken is less helpful, so let's filter them out.

This changes the number of reported packages from 17137 to 10937.

Fixes #243512

###### Things done

Tested `nix-build -A haskell.package-list`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/243601
base-commit: 405d3d38b3f21b05be5344b0dbf31aafc1e72659
