From: "thielema" <thielema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.lapack: re-enabled
Date: Wed, 17 Nov 2021 11:49:18 +0000
Message-ID: <146231.c971505071@nixpkgs.nixlore.dev>
In-Reply-To: <146231@nixpkgs.nixlore.dev>
References: <146231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146231#issuecomment-971505071
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


On Wed, 17 Nov 2021, maralorn wrote:

> And can you maybe also run 
> maintainers/scripts/haskell/regenerate-hackage-packages.sh as part of 
> the commit? (Not mandatory, just a fyi).

It says a lot about downloading and copying and then aborts with:

trying https://github.com/commercialhaskell/all-cabal-hashes/archive/f38385b8e3e064360be513204f114418ea0206de.tar.gz
trying https://github.com/commercialhaskell/all-cabal-hashes/archive/f38385b8e3e064360be513204f114418ea0206de.tar.gz
   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                  Dload  Upload   Total   Spent    Left  Speed
                                  Dload  Upload   Total   Spent    Left  Speed
100   176  100   176    0     0    561      0 --:--:-- --:--:-- --:--:--  562
100   176  100   176    0     0    561      0 --:--:-- --:--:-- --:--:--  562
100 59.6M    0 59.6M    0     0   735k      0 --:--:--  0:01:23 --:--:--  740k
100 59.6M    0 59.6M    0     0   735k      0 --:--:--  0:01:23 --:--:--  740k
building '/nix/store/6ljrg4vgfqk52r7lwi3309zkhrgz64pb-unpacked-cabal-hashes.drv'...
Starting hackage2nix to regenerate pkgs/development/haskell-modules/hackage-packages.nix ...
error: path has a trailing slash
hackage2nix: user error (Error in $: not enough input)
