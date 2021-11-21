From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: move llvmPackages to depsHostHost
Date: Sun, 21 Nov 2021 05:13:18 +0000
Message-ID: <146583.c974757379@nixpkgs.nixlore.dev>
In-Reply-To: <146583@nixpkgs.nixlore.dev>
References: <146583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146583#issuecomment-974757379
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-burns I think that can be fixed! :) We have `pkgsHostHost` now so I think it can be implemented normally. Before we didn't, and I think I was spooked by the fact a conditional was involved with the merely linear bootstrapping. And if you look at `pkgs/stdenv/booter.nix`, one can see `pkgsBuildHost` also has the conditionals, so it's not even unique in that regard!
