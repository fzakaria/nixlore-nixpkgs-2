From: "tommyscholly" <tommyscholly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ocaml-ng.ocamlPackages_latest.ocaml-lsp
Date: Fri, 17 Nov 2023 04:37:19 +0000
Message-ID: <247681.c1815736709@nixpkgs.nixlore.dev>
In-Reply-To: <247681@nixpkgs.nixlore.dev>
References: <247681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247681#issuecomment-1815736709
X-GitHub-Login: tommyscholly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does then result in a linker error when attempting to run `dune build`, using the unstable version of dune_3. With the linker error being "undefined reference to `__isoc23_strtol'"
