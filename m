From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.9_=E2=86=92_2.1.10?=
Date: Sat, 15 Apr 2023 15:54:09 +0000
Message-ID: <226230.c1509877495@nixpkgs.nixlore.dev>
In-Reply-To: <226230@nixpkgs.nixlore.dev>
References: <226230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226230#issuecomment-1509877495
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toastal just overriding the `zfs` package in an overlay will only change the userspace package. You also have to change your `kernelPackages` to something containing the new ZFS kernel package
