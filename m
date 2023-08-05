From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_qmapshack:_1.16.1_=E2=86=92_1.17.0?=
Date: Sat, 05 Aug 2023 18:10:58 +0000
Message-ID: <244704.r1563980508@nixpkgs.nixlore.dev>
In-Reply-To: <244704@nixpkgs.nixlore.dev>
References: <244704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244704#pullrequestreview-1563980508
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 244704` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- qmapshack

`qmapshack` and `qmaptool` launch fine. Both segfault when `-h` is used to print their options, but also seems to happen on the old version. The other tools I don't know how to use, but they print their options fine.

Migration to regular `stdenv.mkDerivation` & other code changes seem fine. LGTM.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
