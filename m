From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Wed, 12 Jun 2024 17:42:14 +0000
Message-ID: <109389.c2163587255@nixpkgs.nixlore.dev>
In-Reply-To: <109389@nixpkgs.nixlore.dev>
References: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389#issuecomment-2163587255
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With digitalocean we shouldn't use dhcp at all https://github.com/nix-community/srvos/blob/4098b95dde07ec1ef75cd2cba1ebdde0576b59f1/nixos/hardware/digitalocean/droplet.nix
