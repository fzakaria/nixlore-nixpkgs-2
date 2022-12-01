From: "kradalby" <kradalby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] headscale: 0.16.4 -> 0.17.0
Date: Thu, 01 Dec 2022 13:35:52 +0000
Message-ID: <203694.c1333780585@nixpkgs.nixlore.dev>
In-Reply-To: <203694@nixpkgs.nixlore.dev>
References: <203694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203694#issuecomment-1333780585
X-GitHub-Login: kradalby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the delay, 

The noise path missing from breaking changes, and `-short` flag was a mishap and I have created a PR to get the noise into the changelog. 

As for the module mentioned in #203446, it might be sensible to port the module over to the [RFC0042 Config Options](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md), which is somewhat done through the `services.headscale.settings` option.

I think the way forward would be to deprecate/removed the old options and then merge the new version? As far as I can see, the old module, and 0.16.4 is in 22.11 release which then will stay compatible?

I will try to take a stab at that today, and ask for feedback.
