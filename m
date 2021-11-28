From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixosTests.keymap.qwertz: reduce platforms in `tested`
Date: Sun, 28 Nov 2021 14:06:11 +0000
Message-ID: <147715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147715
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular, aarch64-linux variant doesn't work on Hydra,
so at least avoid this blocking the 21.11 channel.

Fixes https://github.com/NixOS/nixpkgs/issues/147294
(though the backport will be more important than this PR itself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/147715
base-commit: 0ccf2f5c94f25ecec1be3b213dd42e9489abe95a
