From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setuptools: stable file ordering for sdist
Date: Wed, 02 Dec 2020 19:03:47 +0000
Message-ID: <105680.c737432903@nixpkgs.nixlore.dev>
In-Reply-To: <105680@nixpkgs.nixlore.dev>
References: <105680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105680#issuecomment-737432903
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You may call it "abuse", but this is definitely an extremely common usage of `nix-shell` and is [prominently featured in the documentation](https://nixos.org/guides/ad-hoc-developer-environments.html). And we don't have a good replacement either.

I am aware of that, and it is why I mentioned it. It is also the reason why issues related to hooks are opened; many don't seem to get that `nix-shell` gives the build environment. Documenting this prominently on the website in my opinion shows how big the problem is and makes it only worse. Too much pragmatism there. Unfortunately, we need to consider it.

> > And we don't have a good replacement either.
> 
> Well this is what `nix shell` will be for, right?

Which is why I suppose we would have to wait for the release of `nix` before we can introduce the hook.
