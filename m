From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages tree-wide: Move buildInputs that should be nativeBuildInputs
Date: Tue, 22 Feb 2022 19:06:44 +0000
Message-ID: <161344.c1048120505@nixpkgs.nixlore.dev>
In-Reply-To: <161344@nixpkgs.nixlore.dev>
References: <161344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161344#issuecomment-1048120505
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been running `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` and building LIGO statically in a separate project using this patch. It's not fully getting everything but I found a bunch of stuff that I fixed and amended.
I also did a patch to set `strictDeps` in `buildDunePackage` just to test it out, but I could add it to all the packages that I've touched in this PR.
