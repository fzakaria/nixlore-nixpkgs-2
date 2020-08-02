From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mesa.drivers: build with patchelf's master
Date: Sun, 02 Aug 2020 07:21:16 +0000
Message-ID: <94532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94532
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently using 0.9 (in b59fbf76d2) didn't fully fix the problem.

See https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-667637361

I only verified it builds.  I don't think I have any iris-capable HW at hand.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/94532
base-commit: 005d12190152e3bc534a315568dffcbeecff424f
