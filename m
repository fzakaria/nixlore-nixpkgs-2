From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add changelog argument to Haskell generic-builder.nix
Date: Fri, 09 Apr 2021 15:39:29 +0000
Message-ID: <118911.c816770874@nixpkgs.nixlore.dev>
In-Reply-To: <118911@nixpkgs.nixlore.dev>
References: <118911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118911#issuecomment-816770874
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Ah, yeah, this only changes `meta`, so it shouldn't actually change the hash for any of our haskell packages.  Nothing should have to be rebuilt.  So I imagine this PR would probably be safe to merge.

(I think the reason for the ofborg adding the `rebuild-linux` tags was because I messed up the base branch when submitting the PR!)
