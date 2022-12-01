From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] module system: internalise prefix-stripping logic
Date: Thu, 01 Dec 2022 20:43:11 +0000
Message-ID: <203994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203994
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split out from https://github.com/NixOS/nixpkgs/pull/199363, see discussions there.

Based on top of that PR to avoid conflicts, the first new commit is e9fe624505cb6525be18852c7c53aa3542ce18f3.

Fixes https://github.com/NixOS/nixpkgs/issues/66917.

#### To do before merging:
- [ ] prepare nixos-search for the new declaration format

#### To do after merging:
- [ ] add information about `lib.trivial.manualRevision` to the [release wiki](https://github.com/NixOS/release-wiki)
- [ ] take advantage of these changes in nmd and home-manager

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203994
base-commit: 9063accddd2e68dcc71032459a58399e977374c9
