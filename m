From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfsUnstable:_zfs-2.1.10-unstable-2023-03-15_?= =?utf-8?q?=E2=86=92_zfs-2.1.10-unstable-2023-03-24?=
Date: Mon, 27 Mar 2023 14:44:29 +0000
Message-ID: <223344.c1485248912@nixpkgs.nixlore.dev>
In-Reply-To: <223344@nixpkgs.nixlore.dev>
References: <223344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223344#issuecomment-1485248912
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing in favor of merge request #223408 

The next commit causes issues for me. I'm unsure if this is due to the 6.{2,3}.x patches or what.

Starting @ [`48f376b0c51f24e61bebf7d636285af98e2a7ed7`](https://github.com/openzfs/zfs/commit/48f376b0c51f24e61bebf7d636285af98e2a7ed7), I was getting ZFS modules missing errors, or ELF magic headers missing.
