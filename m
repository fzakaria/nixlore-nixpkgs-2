From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Revert_"Merge_pull_request_#141192_from_helsink?= =?utf-8?q?i-systems/feat/improve=E2=80=A6?=
Date: Sat, 27 Nov 2021 16:42:05 +0000
Message-ID: <147609.c980692458@nixpkgs.nixlore.dev>
In-Reply-To: <147609@nixpkgs.nixlore.dev>
References: <147609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147609#issuecomment-980692458
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this by switching back and forth between Nixpkgs revisions. `rev1 -> rev2` "crashes" Sway while `rev1 -> rev2 + this commit/revert` doesn't "crash" Sway. `nix-build -A nixosTests.switchTest` also still succeeds.

@ofborg test switchTest
