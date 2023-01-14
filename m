From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_[staging]_stdenv:_gcc=5F11_=E2=86=92_gcc=5F12?=
Date: Sat, 14 Jan 2023 00:42:52 +0000
Message-ID: <206907.c1382610798@nixpkgs.nixlore.dev>
In-Reply-To: <206907@nixpkgs.nixlore.dev>
References: <206907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206907#issuecomment-1382610798
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Status:

Currently about ~1,000 breakages total on x86_64-linux, pushed some extra patches for packages and will keep at it for a bit while but this is almost ready for review.

The 2 biggest issues:

- vte no longer compiles with clang (which would require https://github.com/NixOS/nixpkgs/pull/207135 to push aarch64-linux forward)
- xorg-server 1.20 doesn't compile with gcc12 and xorg-server 1.21 has some reported segfaults on NixOS (haven't experienced those through all this time using gcc12 by default)
