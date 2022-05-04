From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_webkitgtk:_2.36.0_=E2=86=92_2.36.1?=
Date: Wed, 04 May 2022 21:07:27 +0000
Message-ID: <170538.c1117939492@nixpkgs.nixlore.dev>
In-Reply-To: <170538@nixpkgs.nixlore.dev>
References: <170538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170538#issuecomment-1117939492
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`liferea` builds fine from upstream `master`. There are a few unstable releases available. I attempted to bisect the fix and arrived at https://github.com/lwindolf/liferea/pull/1048. Not very backportable. @romildo WDYT of packaging unstable `liferea` to fix the build against current `master`? https://hydra.nixos.org/build/175432764
