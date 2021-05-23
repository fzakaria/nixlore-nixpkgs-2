From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: callHackageDirect of package leads to infinite recursion
Date: Sun, 23 May 2021 09:00:39 +0000
Message-ID: <123913.c846529110@nixpkgs.nixlore.dev>
In-Reply-To: <123913@nixpkgs.nixlore.dev>
References: <123913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123913#issuecomment-846529110
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Theoretically we could make tests a separate derivation from the main package, but would be a long term goal to work towards and may very well have other downsides.

One question on that: If someone builds `pkgs.haskellPackages.x` this should by default happen with tests (and hydra building all those packages then tests them implicitly), but if some package references another, this could happen per default without tests. That would fix such problems. Is that a feasible idea?
