From: "gefla" <gefla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Make mongodb-6.0 the default
Date: Wed, 30 Nov 2022 22:12:39 +0000
Message-ID: <203814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203814
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also removes obsolete boost-1.60, mongodb-3.4 and mongodb-3.6.

boost-1.60 is broken on aarch64, is very old and unlikely to be fixed. The only packages depending on it are mongodb-3.4 and mongodb-3.6, both of which are beyond end-of-life themselves.

fixes https://github.com/NixOS/nixpkgs/issues/203080
Part of #ZurichZHF inspired effort to support ZHF https://github.com/NixOS/nixpkgs/issues/199919
backport: release-22.11

@ajs124: Addressed your requests in https://github.com/NixOS/nixpkgs/pull/203517#pullrequestreview-1197751842 (and sorry about the mess in that pull request):
- split into multiple commits
- added end of life notes to aliases.nix
- deleted unreferenced files

@hjones2199

---
GitHub: https://github.com/NixOS/nixpkgs/pull/203814
base-commit: 8c88a47ad978a34959ddc01e25ff552756580aeb
