From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: BlueZ: Auxiliary config files are loaded from the package directory (`input.conf` / `network.conf`)
Date: Mon, 05 Dec 2022 08:48:03 +0000
Message-ID: <204418.c1336969347@nixpkgs.nixlore.dev>
In-Reply-To: <204418@nixpkgs.nixlore.dev>
References: <204418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204418#issuecomment-1336969347
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I feel like this could be easily fixed rather in the [module](https://github.com/NixOS/nixpkgs/blob/61a8a98e6d557e6dd7ed0cdb54c3a3e3bbc5e25c/nixos/modules/services/hardware/bluetooth.nix#L89) by adding 2 more options for `inputs` and `network` under `hardware.bluetooth.pofiles` (?)
Let me see if I can carve out some time later this week..
