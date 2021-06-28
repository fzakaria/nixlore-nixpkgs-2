From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: add hydra-build-products
Date: Mon, 28 Jun 2021 19:11:03 +0000
Message-ID: <92969.c869949676@nixpkgs.nixlore.dev>
In-Reply-To: <92969@nixpkgs.nixlore.dev>
References: <92969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92969#issuecomment-869949676
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree.

Even though in practice I hope Tow-Boot dislodges the need for distribution-built U-Boot binaries, we don't actually customize the builds\*, so they are a source of "true to upstream" U-Boot, and this would still have value, in having binaries more readily accessible.

\* some patches may not have been sent upstream yet, but are not meant to change the actual behaviour.
