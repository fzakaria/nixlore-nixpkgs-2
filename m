From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: r-modules/generic-builder.nix does not run tests, contrary to code comment
Date: Wed, 23 Sep 2020 17:02:04 +0000
Message-ID: <98575.c697702337@nixpkgs.nixlore.dev>
In-Reply-To: <98575@nixpkgs.nixlore.dev>
References: <98575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98575#issuecomment-697702337
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be noted that `R CMD INSTALL` only tests that the package can be loaded, `R CMD check` is needed to run the actual tests and an assortment of other QC checks.
