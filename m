From: "tmountain" <tmountain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fairymax: enable clang/darwin build
Date: Fri, 19 Feb 2021 22:10:17 +0000
Message-ID: <113728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113728
X-GitHub-Login: tmountain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a simple change to make fairymax build on darwin. It's the default engine for xboard, so it'd be nice to have it work. The `-Wno-return-type` flag is necessary because clang is more strict than gcc and will fatal on this warning.

###### Things done

- Built on platform(s)
   - [X] NixOS
   - [X] macOS
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/113728
base-commit: a86974cf908175889634b9d6f4e434cfdbd2d814
