From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.packages: deal with evaluation fall out of most recent stackage update
Date: Wed, 19 May 2021 13:36:53 +0000
Message-ID: <123683.c844114040@nixpkgs.nixlore.dev>
In-Reply-To: <123683@nixpkgs.nixlore.dev>
References: <123683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123683#issuecomment-844114040
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, this looks like it gets everything evaluating again with `nix-env --query --available --out-path --file ./. --show-trace`.  Please feel free to merge this in.
