From: "bendi-github" <bendi-github@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Thu, 03 Apr 2025 17:50:31 +0000
Message-ID: <259641.c2776527816@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-2776527816
X-GitHub-Login: bendi-github
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I wanted to try out the new cosmic PR today and noticed that my machine tried to build "cosmic-comp" from source (which failed, because I ran out of memory).
> > 
> > I tested whether the package is in the cache
> > As per https://wiki.nixos.org/wiki/Binary_Cache
> > `curl https://cache.nixos.org/sw0ikccc9mqpnf5givbh9xa3nxs84dyn.narinfo`
> > shows that the package is in the cache.
> > 
> > As far as I can tell this behavior is caused by the override in the [module definition](https://github.com/thefossguy/nixpkgs/blob/64ce11200739d82a67cf73c0a43f2775f15e5809/nixos/modules/services/desktop-managers/cosmic.nix#L49)
> > Is this intended? To me it seems like most of cosmic's users would be using the nixos module and therefore not benefit from the binary cache.
> 
> Is there a reason to disable XWayland in the module?

https://github.com/lilyinstarlight/nixos-cosmic/blob/cd185ca7ed5fc0ad766370abc48294abe36dec52/nixos/cosmic/module.nix#L63
