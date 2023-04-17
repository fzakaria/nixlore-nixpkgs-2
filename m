From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.9_=E2=86=92_2.1.10?=
Date: Mon, 17 Apr 2023 05:44:44 +0000
Message-ID: <226230.c1510737162@nixpkgs.nixlore.dev>
In-Reply-To: <226230@nixpkgs.nixlore.dev>
References: <226230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226230#issuecomment-1510737162
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Big showstopper**:

I've been advised that 2.1.10 is practically considered broken due to https://github.com/openzfs/zfs/issues/14753. We can either include a revert for https://github.com/openzfs/zfs/commit/4b3133e671b958fa2c915a4faf57812820124a7b (the 2.1 backport of https://github.com/openzfs/zfs/commit/519851122b1703b8445ec17bc89b347cea965bb9) or wait for a hopefully swift 2.1.11. It seems the ZFS devs are very aware how necessary this is, based on a brief conversation I had in #zfsonlinux
