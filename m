From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-22.11] ploticus: Fix PREFAB settings, add test
Date: Sun, 19 Feb 2023 09:08:33 +0000
Message-ID: <217107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217107
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously, I would get

    pl: error 22: Cannot open specified scriptfile (@out@/share/ploticus/prefabs/chron.pl)

and it seems the PREFAB setting last changed in
https://github.com/NixOS/nixpkgs/commit/fbc4b41e692f04511f063d1ec2b438c4d47775eb
didn't quite work.

So this adds a test to demonstrate the issue, and fixes it by substituting the placeholder.

(cherry picked from commit ea4d2f7e6110b7016e9f2ef41cfd7df945877078, backport of https://github.com/NixOS/nixpkgs/pull/216926)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/217107
base-commit: f27a4e2f6a3a23b843ca1c736e6043fb8b99acc1
