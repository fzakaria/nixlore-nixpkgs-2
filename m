From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] squashfsTools: add NixOS cdrom boot as passthru test
Date: Sun, 01 Aug 2021 09:36:48 +0000
Message-ID: <132292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132292
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the same test which blocks nixos-unstable-small:tested. It recently caused a long blockage, due to a regression in squashfsTools itself corrupting the iso image - see #132286.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132292
base-commit: bc3416a2dddd3c7a2a3182373c392292ed8e22b6
