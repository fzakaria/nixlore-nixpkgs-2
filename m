From: "Niki4tap" <Niki4tap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It is too easy to feed wrong hash into `fetchpatch`
Date: Thu, 17 Aug 2023 10:54:36 +0000
Message-ID: <249641.c1682068717@nixpkgs.nixlore.dev>
In-Reply-To: <249641@nixpkgs.nixlore.dev>
References: <249641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249641#issuecomment-1682068717
X-GitHub-Login: Niki4tap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that evaluating is not enough, since fixed-output derivations have their hash derived from the contents of the built derivation. You'd have to fetch the thing again to know what hash it actually has.

Sorry, that's what I meant

> I'm not aware of a Nix option to rebuild every FOD, but you probably don't want that either.

Maybe not every, but at least one-offs just to test things like this in `nix repl`

> Some documentation: https://nixos.org/manual/nix/unstable/language/advanced-attributes#adv-attr-outputHash

I guess, though I kinda expected something in big red text, mentioning `fetchpatch` and the words "...never ever ever..."
