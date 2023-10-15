From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dagger: Package may violate trademark policy
Date: Sun, 15 Oct 2023 12:52:32 +0000
Message-ID: <260848.c1763380482@nixpkgs.nixlore.dev>
In-Reply-To: <260848@nixpkgs.nixlore.dev>
References: <260848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260848#issuecomment-1763380482
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While bundling upstream binaries is possible in nixpkgs, it goes against the spirit of Nix: we loose the ability to analyse the static dependency graph to find vulnerable dependencies, we have to conform to the upstream supported architectures, etc... 
Would a rename to `dagger-source` or something close be acceptable for you @shykes ?
