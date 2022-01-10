From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix-shell -A ocamlPackages.X` doesn't work if `X` contains `createFindlibDestdir = true`
Date: Mon, 10 Jan 2022 16:28:42 +0000
Message-ID: <121991.c1009061536@nixpkgs.nixlore.dev>
In-Reply-To: <121991@nixpkgs.nixlore.dev>
References: <121991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121991#issuecomment-1009061536
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed via a3ab43d3a45338f845a0f8a12ed34e84c8b79dae. Note that running `configurePhase` will be problematic now, though.
