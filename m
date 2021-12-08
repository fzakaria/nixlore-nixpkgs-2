From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [staging-next] Revert "util-linux: fix static build"
Date: Wed, 08 Dec 2021 05:39:51 +0000
Message-ID: <149530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149530
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 1f0ef842ca88a57613faf1ef4cd9a5d4e77efd81.  The underlying issue was fixed in 2ebeb02a99a ("stdenv/setup: tell libtool about library paths"), so we don't need a workaround in util-linux any more.

@SCOTT-HAMILTON, https://github.com/NixOS/nixpkgs/pull/144749 was merged two days before https://github.com/NixOS/nixpkgs/pull/147429 was opened.  Since static stuff is moving quite quickly in Nixpkgs at the moment, it's worth checking whether an issue still exists on staging before submitting a fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/149530
base-commit: a254c225b61fbfb477aa1a135ee41ea9aa209c66
