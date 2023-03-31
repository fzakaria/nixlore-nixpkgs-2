From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gscan2pdf: disable a dubiously failing test
Date: Fri, 31 Mar 2023 16:36:37 +0000
Message-ID: <224094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224094
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This temporarily disable a test failing after a patch imagemagick
update (https://github.com/NixOS/nixpkgs/pull/223277).

This might be either a regression in imagemagick or a picky matching
in that particular test.

Nevertheless rest of the software remains usable,
so I think we can simply disable this test for now.

Nixpkgs issue: https://github.com/NixOS/nixpkgs/issues/223446
Upstream issue: https://sourceforge.net/p/gscan2pdf/bugs/417/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/224094
base-commit: 1c0ae9981bda21df665db7f9692562589ef96eb1
