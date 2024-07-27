From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Review package examples from manual
Date: Sat, 27 Jul 2024 23:39:18 +0000
Message-ID: <253291.c2254283073@nixpkgs.nixlore.dev>
In-Reply-To: <253291@nixpkgs.nixlore.dev>
References: <253291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253291#issuecomment-2254283073
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I read today this part of our docs:

https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes

And it is not stated firmly whether using a function as an `mkDerivation` argument is better then the old `rec {}` option. I was wondering if that's intentional, and whether there are reasons not to use a function as an `mkDerivation` argument. I was pretty sure until I read this part that there is a strong consensus in favor of using `finalAttrs:` instead of `rec {}`... cc @roberth as the main pusher of the `finalAttrs:` pattern.
