From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: add SAML `providerName` option.
Date: Thu, 18 Aug 2022 18:06:19 +0000
Message-ID: <187246.c1219784146@nixpkgs.nixlore.dev>
In-Reply-To: <187246@nixpkgs.nixlore.dev>
References: <187246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187246#issuecomment-1219784146
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Arbitrary options are allowed in `hedgedoc.settings` but it's not obvious by looking at the available options or even the source itself.
> 
> https://github.com/NixOS/nixpkgs/blob/69347cc5fc2a1835bfa98230829184c567de1561/nixos/modules/services/web-apps/hedgedoc.nix#L979
> 
> The module is inconstistent with the rest of NixOS because some options are documented but others not. I would prefer to remove all the options in `settings` and simply refer to upstream documentation for the release, but it's not a no-go for me.

Ok fair enough, what should we do then?

Don't you think we could just merge this PR and refactor in the next PR ? I could take care of it if I have enough information to do it.
