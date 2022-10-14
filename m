From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv2v: Remove restrictive bounds check
Date: Fri, 14 Oct 2022 15:09:08 +0000
Message-ID: <195540.c1279134480@nixpkgs.nixlore.dev>
In-Reply-To: <195540@nixpkgs.nixlore.dev>
References: <195540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195540#issuecomment-1279134480
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you remove `sv2v` from `pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml` and run `maintainers/scripts/haskell/regenerate-hackage-packages.sh` and commit the changes, it makes it a little easier for us to test these types of PRs.
