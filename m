From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/undervolt: misc cleanups / fixes
Date: Sat, 27 Jun 2020 18:26:59 +0000
Message-ID: <90144.c650597755@nixpkgs.nixlore.dev>
In-Reply-To: <90144@nixpkgs.nixlore.dev>
References: <90144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90144#issuecomment-650597755
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I thought the errors are fairly clear IMO

You're the person who made the change, of course they're clear to you ;)

20.09 will be getting a few other changes to undervolt, so I think we should just include it either way.

> Why would it have to be a string?

For some reason I thought we don't have floats in Nix, my bad. No idea where I got that idea from.

> Do you see any other potential downsides to keeping them as integers or do you feel strongly about reverting them back to strings?

Not anymore.   

Though perhaps we could use `oneOf [ int str ]` instead? Then it wouldn't break anything.

In fact, I've already gone ahead and done it, see https://github.com/NixOS/nixpkgs/pull/91680
