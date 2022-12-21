From: "richousrick" <richousrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid nftables configuration flushes rulesets.
Date: Wed, 21 Dec 2022 20:02:48 +0000
Message-ID: <207058.c1362027894@nixpkgs.nixlore.dev>
In-Reply-To: <207058@nixpkgs.nixlore.dev>
References: <207058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207058#issuecomment-1362027894
X-GitHub-Login: richousrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh sorry, I was not aware of that. 
Did I misunderstand the documentation, or is it incorrect where it says that the ruleset will be updated atomically?
https://github.com/NixOS/nixpkgs/blob/0938d73bb143f4ae037143572f11f4338c7b2d1c/nixos/modules/services/networking/nftables.nix#L94

I read that as meaning that the changes will be automatically applied after rebuild, not after restart.
