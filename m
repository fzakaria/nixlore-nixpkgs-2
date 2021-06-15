From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ucarp: init at 1.5.2 / nixos/ucarp: init / nixos/test/ucarp: init
Date: Tue, 15 Jun 2021 16:37:35 +0000
Message-ID: <126785.c861655325@nixpkgs.nixlore.dev>
In-Reply-To: <126785@nixpkgs.nixlore.dev>
References: <126785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126785#issuecomment-861655325
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am completely with you regarding keeping secrets out of the nix store, @aanderse.

Thus, I removed the `pass` option and exclusion logic between `pass` and `passwordFile`.
This way the code is smaller and no password lands in the nix store, which was never designed to hold secrets anyway.

Could you please take another look? Thanks.
