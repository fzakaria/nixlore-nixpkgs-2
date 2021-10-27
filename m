From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notcurses: 2.4.2 -> 2.4.8
Date: Wed, 27 Oct 2021 07:30:55 +0000
Message-ID: <143031.c952619765@nixpkgs.nixlore.dev>
In-Reply-To: <143031@nixpkgs.nixlore.dev>
References: <143031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143031#issuecomment-952619765
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The checksum was not in the correct format. If you have nixpkgs checked out you an do `nix-prefetch -I nixpkgs=$(pwd) notcurses`.
If you don't have `nix-prefetch` installed, you can run `nix-shell -p nix-prefetch --command "nix-prefetch -I nixpkgs=$(pwd) notcurses"`.
There is also [nix-update](https://github.com/Mic92/nix-update/) which can automate some of the steps above including modifying the nix expressions when updating packages.
