From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gmic:_3.2.0_=E2=86=92_3.2.1?=
Date: Sun, 19 Feb 2023 11:07:53 +0000
Message-ID: <217086.c1435958660@nixpkgs.nixlore.dev>
In-Reply-To: <217086@nixpkgs.nixlore.dev>
References: <217086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217086#issuecomment-1435958660
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The message is clear to me:

> In file included from /build/source/src/FilterSelector/FiltersModelReader.cpp:41:
/nix/store/gvs63afis09j2g0h63nlralbfbcingyg-**gmic-3.2.1-dev**/include/gmic.h:191:21: fatal error: gmic.cpp: No such file or directory
  191 | #define cimg_plugin "gmic.cpp"

Somehow it exposes some bug from gmic.
