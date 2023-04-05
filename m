From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] lisp-modules: replace with an implementation based on github:uthar/nix-cl
Date: Wed, 05 Apr 2023 06:20:05 +0000
Message-ID: <218870.c1496977211@nixpkgs.nixlore.dev>
In-Reply-To: <218870@nixpkgs.nixlore.dev>
References: <218870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218870#issuecomment-1496977211
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is a good question if we want to set `hydraPlatforms` to `[]` outside a known-used set (similar to the set of stuff in the old `lispPackages` I guess). As far as I understand, dependencies of things built on Hydra will be available as paths in binary cache even though they won't have job names, so no need to bother too much with tracking closures there.
