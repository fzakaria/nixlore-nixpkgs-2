From: "raehik" <raehik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.heystone: fix darwin dylibs
Date: Wed, 08 Feb 2023 19:09:55 +0000
Message-ID: <214680.c1423108566@nixpkgs.nixlore.dev>
In-Reply-To: <214680@nixpkgs.nixlore.dev>
References: <214680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214680#issuecomment-1423108566
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> _edit_: I'm not sure what is going on, but it seems like that didn't work either: https://github.com/NixOS/nixpkgs/pull/214680/checks?check_run_id=11115747683.

@cdepillabout is that run not aarch64-darwin? It looks like the original Hydra logs were x86_64-darwin, which pass here. That log seems to be complaining about some missing Nix attributes in aarch64-darwin (which seems quite strange, but unrelated to the dylib problem).
