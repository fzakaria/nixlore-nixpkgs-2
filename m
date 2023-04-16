From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_zfs:_2.1.9_=E2=86=92_2.1.10?=
Date: Sun, 16 Apr 2023 12:42:51 +0000
Message-ID: <226230.c1510363133@nixpkgs.nixlore.dev>
In-Reply-To: <226230@nixpkgs.nixlore.dev>
References: <226230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226230#issuecomment-1510363133
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco I slapped the `NOTE:` on both `zfs` and `zfsUnstable` with the same if. I’m not entirely sure though if `isx86_64` is better than `not isaarch64`. Has anyone looked at, I dunno, RISC or other platform for this? I suppose erring on this side is better at least in that 6.1 _is_ an LTS kernel.
