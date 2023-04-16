From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.9_=E2=86=92_2.1.10?=
Date: Sun, 16 Apr 2023 11:56:41 +0000
Message-ID: <226230.r1386911138@nixpkgs.nixlore.dev>
In-Reply-To: <226230@nixpkgs.nixlore.dev>
References: <226230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226230#pullrequestreview-1386911138
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So from what I can tell, the issue with 6.2 still exists on aarch64 with both `zfs` and `zfsUnstable`, but 6.2 *is* now compatible with the stable release. So I think the `latestCompatibleLinuxPackages` for both `zfs` and `zfsUnstable` should be 6.2 except for aarch64 where it should be 6.1. Does that sound right?
