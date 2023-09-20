From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Write meta attribute as JSON into the derivation
Date: Wed, 20 Sep 2023 13:42:36 +0000
Message-ID: <256296.c1727761620@nixpkgs.nixlore.dev>
In-Reply-To: <256296@nixpkgs.nixlore.dev>
References: <256296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256296#issuecomment-1727761620
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If this feature is important, implement it properly in Nix. No need to wait for CA derivations.

I like to split improvements into three phases:

1) make it work (here comes the benefit)
2) make it correct (fix the bugs)
3) make it fast (CA derivations / Nix allowing derivation inputs not impacting hashing)
