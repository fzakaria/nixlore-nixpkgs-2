From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ns-3: delete
Date: Sat, 17 Oct 2020 15:06:39 +0000
Message-ID: <100770.c711026448@nixpkgs.nixlore.dev>
In-Reply-To: <100770@nixpkgs.nixlore.dev>
References: <100770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100770#issuecomment-711026448
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure why providing a (slightly outdated) package is a disservice. Ubuntu 20.04 provides the same version https://packages.ubuntu.com/focal/ns3 and last commit is ~1 year old.
The package is non trivial, non broken and it's not like having an older version is a security hazard either.
I pushed this package because I am the https://github.com/direct-code-execution/ns-3-dce maintainer and I thought ns-3 would have a lot to gain using nix since their custom package management is broken, with many dependencies. I never had the time to properly disseminate the nix knowledge to the ns3 community sadly and the odds of me doing so are decreasing.
I think we could move this to an ns-3 flake when flakes get available ?
