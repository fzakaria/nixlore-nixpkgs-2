From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: make codegen-units configurable
Date: Fri, 15 Oct 2021 03:17:07 +0000
Message-ID: <132721.c943952887@nixpkgs.nixlore.dev>
In-Reply-To: <132721@nixpkgs.nixlore.dev>
References: <132721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132721#issuecomment-943952887
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could use make it instead use `enableParallelBuilding`, like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/generic-builder.nix#L111 ?

I don't super like the default of this being `"$NIX_BUILD_CORES"` because it's its kinda like advertising we can "bash inject", ourselves haha.
