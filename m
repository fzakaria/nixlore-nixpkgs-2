From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gccCrossStageStatic: enable dynamic libraries, rename it
Date: Mon, 17 Jul 2023 20:35:41 +0000
Message-ID: <238154.c1638834860@nixpkgs.nixlore.dev>
In-Reply-To: <238154@nixpkgs.nixlore.dev>
References: <238154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238154#issuecomment-1638834860
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `assert` against an attrset field caused the non-determinism regression: https://github.com/NixOS/nixpkgs/issues/244045 (a patch for `nix` to ease reproducibility: https://github.com/NixOS/nix/pull/8711)
