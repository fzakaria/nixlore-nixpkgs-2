From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 11:26:23 +0000
Message-ID: <167016.c1087437549@nixpkgs.nixlore.dev>
In-Reply-To: <167016@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#issuecomment-1087437549
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could add a release-cuda.nix in pkgs/top-level that is buildable by a Hydra

I think this would be nice! I was actually thinking it would be nice to have exposed in nixpkgs a slightly larger list, including the things we expect to stay unbroken: cuda-enabled pytorch, etc. The rationale would be: to have an explicit criterion as to whether the "cuda world" is in an acceptable state.

> I suppose it's possible to also import such file into a flake and expose the tests under checks, but I am not sure about that

Oh, this is exactly the approach that zimbatm's nixpkgs-unfree implements, and from which I'm borrowing
