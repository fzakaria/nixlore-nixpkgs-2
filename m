From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{math-functions,mockery}: dontCheck
Date: Mon, 06 Jul 2020 06:51:51 +0000
Message-ID: <92374.c654049012@nixpkgs.nixlore.dev>
In-Reply-To: <92374@nixpkgs.nixlore.dev>
References: <92374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92374#issuecomment-654049012
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`math-functions` case [has been reported](https://github.com/NixOS/nixpkgs/issues/92366#issuecomment-653931411) upstream already; I don't think it's exactly clear why but different libc is probably what triggered this.
