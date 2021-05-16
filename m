From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.6.0
Date: Sun, 16 May 2021 07:03:04 +0000
Message-ID: <116697.c841778595@nixpkgs.nixlore.dev>
In-Reply-To: <116697@nixpkgs.nixlore.dev>
References: <116697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116697#issuecomment-841778595
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue 06 Apr 2021, ninjin wrote:
> 
> On Sun 04 Apr 2021, Samuel Ainsworth wrote:
> > 
> > there's also https://github.com/NixOS/nixpkgs/pull/118483. right now we're all stuck on test failures AFAIU
> 
> Indeed, v1.6.0 really has proven to be challenging although I am optimistic to have this resolved shortly. On the flip side, we now have a few battle hardened Julia/Nix porters after having smashed their heads against a wall for about a week. =)

A v1.6.x source-based derivation proved to be one hard nut to crack [1], but there is now a PR with a working derivations for v1.6.1 by patching the official binary release [2]. While not ideal, it should get you guys up and happily hacking with a supported and up-to-date version of Julia. Not sure if it will suffice to close the issue if merged, but you tell me.

[1]: https://github.com/NixOS/nixpkgs/pull/117881
[2]: https://github.com/NixOS/nixpkgs/pull/123188
