From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.hex:_1.3.0_=E2=86=92_1.4.0?=
Date: Sat, 31 Oct 2020 18:56:00 +0000
Message-ID: <101897.r521161432@nixpkgs.nixlore.dev>
In-Reply-To: <101897@nixpkgs.nixlore.dev>
References: <101897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101897#pullrequestreview-521161432
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM, nixpkgs-review on x86_64 linux succeeds.

`useDune2` for `fiat-p256` is good and is required for 0.2.2 anyways. Btw, I looked into updating `fiat-p256`, `hacl_x25519` and `cstruct` the past few days and seems like we have a bit of a dependency hell with ppx in store, since it seems we need at least 3 different versions of `ppxlib` in `nixpkgs` in the future.

Reviewed-by: sternenseemann <sternenseemann@users.noreply.github.com>
