From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reanimate-svg: disable tests & unmark broken
Date: Wed, 22 Jun 2022 18:53:34 +0000
Message-ID: <178511.c1163489733@nixpkgs.nixlore.dev>
In-Reply-To: <178511@nixpkgs.nixlore.dev>
References: <178511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178511#issuecomment-1163489733
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schuelermine

That's correct!  Remove the package from `configuration-hackage2nix/broken.yaml` and re-run `maintainers/scripts/haskell/regenerate-hackage-packages.sh`.
