From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Tue, 19 Jan 2021 12:56:12 +0000
Message-ID: <108938.c762823368@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-762823368
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of code generation of cabal2nix is in an external dependency, so I had to open two PRs.
The dependency is itself on Hackage, so we may have to wait until the change propagates to Stackage LTS and then Nixpkgs, unless peti will use an override or something: I'm not familiar with the cabal2nix workflow.
