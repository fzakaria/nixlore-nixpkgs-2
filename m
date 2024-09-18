From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] Review package examples from manual
Date: Wed, 18 Sep 2024 10:34:33 +0000
Message-ID: <253291.c2358114224@nixpkgs.nixlore.dev>
In-Reply-To: <253291@nixpkgs.nixlore.dev>
References: <253291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253291#issuecomment-2358114224
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Most of them are using `rec` instead of the `finalAttrs` pattern (I'm not sure what it's formally called), see
> 
> For what it's worth, I think part of the problem is that many builders still do not support explicitly-recursive attrsets.
> 
> #234651 introduces helpers which would make it much easier to support the pattern in all builders, FWIW

It's worth considering the eval time impact to nixpkgs as a whole too. I don't quite remember where, but I vaguely recall reading that a not-insignificant portion of the eval time is from derivations utilizing the `finalAttrs` pattern.
