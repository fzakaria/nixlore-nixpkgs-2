From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_stdenv/check-meta:_add_hint_to_NIXPKGS=5FALLOW?= =?utf-8?q?=5F*_for_unfree/broken/=E2=80=A6?=
Date: Thu, 05 Nov 2020 13:18:53 +0000
Message-ID: <101833.r524249929@nixpkgs.nixlore.dev>
In-Reply-To: <101833@nixpkgs.nixlore.dev>
References: <101833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101833#pullrequestreview-524249929
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

If flakes weren't still experimental, I'd also add that they prevent Nix from reading the environment variables by default, which is mitigated by using the `--impure` flag.

Reviewed-by: vikanezrimaya <vikanezrimaya@users.noreply.github.com>
