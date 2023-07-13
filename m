From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkgsCross.gnu64.stdenv` fails to build on `x86_64-linux`
Date: Thu, 13 Jul 2023 19:00:57 +0000
Message-ID: <243176.c1634746599@nixpkgs.nixlore.dev>
In-Reply-To: <243176@nixpkgs.nixlore.dev>
References: <243176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243176#issuecomment-1634746599
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exciting! Will that link up with some of the work being done for #87909?

I am very much in favor of that PR.  If we can get consensus around it being a good idea (which I think it is) then I will certainly implement it.

Also: once I fix this I will add `pkgsCross.gnu64.stdenv` to `pkgs.tests.cross.sanity` so this doesn't happen again:

- https://github.com/NixOS/nixpkgs/issues/243320
