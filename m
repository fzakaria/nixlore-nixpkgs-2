From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openrgb: 0.8 -> 0.9
Date: Mon, 21 Aug 2023 20:54:19 +0000
Message-ID: <250358.c1687029526@nixpkgs.nixlore.dev>
In-Reply-To: <250358@nixpkgs.nixlore.dev>
References: <250358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250358#issuecomment-1687029526
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do I need to do anything else in particular to test this package? I get `Cannot mix incompatible Qt library (5.15.9) with this library (5.15.10)` at runtime.
> 
> Did you see this when running `openrgb`? I failed to reproduce that. 

Yeah, just did a nixpkgs-review pr 250358 and ./results/openrgb/bin/openrgb. Might just be something weird with 5.15.10 not in nixos-unstable yet and i'm using 5.15.9 still 

EDIT: well i get the same result when building from master so just ignore my runtime result executing the binary directly, i guess.
