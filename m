From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Mon, 16 May 2022 19:01:51 +0000
Message-ID: <95536.c1128028396@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-1128028396
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj I believe that's part of this bigger problem: https://github.com/NixOS/nix/issues/719. Also it depends on whether `pkgs.fetch*` or `builtins.fetch*` is used to get nixpkgs, because with the former the caching happens with the Nix store, whereas with the latter the caching happens additionally with `~/.cache/nix`. Not sure how it all plays together at this moment.
