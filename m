From: "gvolpe" <gvolpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dconf2nix: init at 0.5.0
Date: Sat, 08 Aug 2020 12:07:51 +0000
Message-ID: <94891.c670921508@nixpkgs.nixlore.dev>
In-Reply-To: <94891@nixpkgs.nixlore.dev>
References: <94891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94891#issuecomment-670921508
X-GitHub-Login: gvolpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really understand how Spago is built :confused: . I see it has a [similar derivation](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/purescript/spago/spago.nix) but on the Github repository there's no `default.nix` file.

OTOH `vaultenv` has a very simple [default.nix](https://github.com/channable/vaultenv/blob/master/default.nix) in the Github repository but it uses Static Haskell Nix which is only supported by Stack AFAIU and I'm using Cabal.

I think the issue here with my derivation is due to my [default.nix](https://github.com/gvolpe/dconf2nix/blob/master/default.nix) calling `cabal2nix`? If so, any suggestions on what's the approach I should follow? Because I need that `default.nix` to build the project locally and on the CI build, and the `shell.nix` for my local dev env.

Any help much appreciated :bow:
