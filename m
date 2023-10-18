From: "jhvst" <jhvst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libedgetpu: package and provide nixos module
Date: Wed, 18 Oct 2023 12:26:07 +0000
Message-ID: <188719.c1768343497@nixpkgs.nixlore.dev>
In-Reply-To: <188719@nixpkgs.nixlore.dev>
References: <188719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188719#issuecomment-1768343497
X-GitHub-Login: jhvst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I started working on a module over at https://github.com/jhvst/nix-config/blob/main/nixosModules/frigate/flake.nix

It does not currently work (missing udev rules etc.) but at least it loads the libraries properly currently. It's a container, so it is supposed to be run like in here: https://nixos.wiki/wiki/NixOS_Containers and https://www.tweag.io/blog/2020-07-31-nixos-flakes/

@naggie have you got Frigate to work with the libedgetpu flake?
