From: "deemp" <deemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-language-server provides its own GHC in a devshell
Date: Sat, 15 Apr 2023 13:14:42 +0000
Message-ID: <225895.c1509820597@nixpkgs.nixlore.dev>
In-Reply-To: <225895@nixpkgs.nixlore.dev>
References: <225895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225895#issuecomment-1509820597
X-GitHub-Login: deemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn, what do you mean by `via the packages list of ghc with packages set`? 

As you can see, [here](https://github.com/deemp/gists/blob/d6ec5c859dc6c3e979282fdc1b2bf595c671c239/hlsBringsGHC/flake.nix#L12), I used `pkgs.haskell.packages.ghc902` and got that strange behavior.
