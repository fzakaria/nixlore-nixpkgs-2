From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-install can't link pandoc-types
Date: Sat, 03 Sep 2022 19:30:09 +0000
Message-ID: <189336.c1236186652@nixpkgs.nixlore.dev>
In-Reply-To: <189336@nixpkgs.nixlore.dev>
References: <189336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189336#issuecomment-1236186652
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved! After checking the store for problems with `nix store verify --all`, I then repaired each reported problem. For example:

    sudo nix store repair /nix/store/bbgmrb37psjkkpxly60zg9w56sfyszrq-pandoc-types-1.22.2.1

And now it builds!
