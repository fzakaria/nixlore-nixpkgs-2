From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opencascade-occt_7-4 init version freeze at 7.4.0p1
Date: Mon, 05 Sep 2022 14:05:49 +0000
Message-ID: <189762.c1237089947@nixpkgs.nixlore.dev>
In-Reply-To: <189762@nixpkgs.nixlore.dev>
References: <189762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189762#issuecomment-1237089947
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So it is just a hypothetical use case? nixpkgs tries to keep as little versions of software as possible to reduce maintenance burden of old and dated versions of software.

I know someone who is currently doing gsoc that would have an issue solved if this was merged.

I'll happily commit to maintaining it, and if it causes any tree wide issues I'm fine with dropping it. Ideally it would be temporary like was done with e.g. xmonad_0_17_0



> I think we should only add the pinned 7.4 version if it is required for a package in nixpkgs. So when adding `topologic` to nixpkgs, it would be okay to add the pinned 7.4 version of opencascade.
> 
> If we add it, it should be in a `opencascade-occt/7.4.nix` file instead of a separate directory.

I mean it could be a part of a topologic pr then, but I'll probably not have that done anytime soon.

If it's not able to be merged before I'll just have people clone the branch I'm pushing from and install
it with that until then I suppose.
