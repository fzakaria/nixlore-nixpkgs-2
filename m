From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: reusable assertions
Date: Wed, 17 May 2023 15:33:13 +0000
Message-ID: <207187.c1551618224@nixpkgs.nixlore.dev>
In-Reply-To: <207187@nixpkgs.nixlore.dev>
References: <207187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207187#issuecomment-1551618224
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil The built-in idea is valid but hard and isn't going anywhere anytime soon, unless you commit time (I wish _I_ could). Until then, this is the solution that people want use, and they'll be happy to migrate to something better when it comes along.
Note also that architecturally, the module functions `mk*Module` are coupled to _this_ module.

TODO
 - [ ] rebase
 - [ ] add the module to `lib.modules`. `lib.modules.modules.assertions`?
 - [ ] add to flake as `.modules.generic.assertions`?
