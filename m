From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Binary Build of Julia 1.7: julia_17-bin
Date: Thu, 02 Dec 2021 21:48:49 +0000
Message-ID: <148339.c985027874@nixpkgs.nixlore.dev>
In-Reply-To: <148339@nixpkgs.nixlore.dev>
References: <148339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148339#issuecomment-985027874
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I noticed that the following packages are outdated:
- julia-lts (1.0.4)
- julia-lts-bin (1.0.5)

The current LTS release is 1.5.4 and the source can be found [here](https://julialang.org/downloads/#long_term_support_release).

Also I noticed that the 1.6 binary build can neither be found on https://search.nixos.org/packages, nor with `nix-env -qaP julia_16-bin` although I can install it just fine with `nix-env -iA nixpkgs.julia_16-bin`.

Can anyone shine some light on these issues?
