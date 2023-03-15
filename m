From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-ng.ocamlPackages_5_0: add to Hydra
Date: Wed, 15 Mar 2023 13:46:24 +0000
Message-ID: <220894.c1470039810@nixpkgs.nixlore.dev>
In-Reply-To: <220894@nixpkgs.nixlore.dev>
References: <220894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220894#issuecomment-1470039810
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IMHO, if there are issues with the search facility, then these issues should be addressed at the level of search/indexing (i.e., not what is proposed in this PR).

Search issues can be fixed by making `pkgs/top-level/packages-config.nix` recurse into `ocaml-ng` which will then be used by the NixOS search indexer. You can take inspiration from what we are doing for Haskell:

https://github.com/NixOS/nixpkgs/blob/3d02414b60f33bfeb1a0087ed502bc458c886478/pkgs/top-level/packages-config.nix#L42-L47
