From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir-ls: init at 0.5.0
Date: Sat, 26 Sep 2020 17:41:05 +0000
Message-ID: <97245.c699525888@nixpkgs.nixlore.dev>
In-Reply-To: <97245@nixpkgs.nixlore.dev>
References: <97245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97245#issuecomment-699525888
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have updated my repo with overlay. Now it can be mostly copied to the NixPkgs almost as is. It adds support for ElixirLS, ErlangLS and Sourcer as well as adding `fetchMixDeps` and `buildMix'` derivation builders.

Do you plan to contribute these? It might be useful to get the conversation going as the elixir infra in nixpkgs needs some love. I do know that there's a crowd that prefer the lockfiles to be turned into `deps.nix` files https://github.com/nix-community/vgo2nix, and then there's the method you use here which has some downsides (just look at some of the rust issues we've had to now create https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/rust/fetchCargoTarball.nix).
