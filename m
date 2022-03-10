From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LXD is not using nftables
Date: Thu, 10 Mar 2022 19:08:40 +0000
Message-ID: <163565.c1064398511@nixpkgs.nixlore.dev>
In-Reply-To: <163565@nixpkgs.nixlore.dev>
References: <163565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163565#issuecomment-1064398511
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> like DHCP not working for new containers.

Yeah, that's as far as I've got, too :-/

https://gist.github.com/Patryk27/32c1a210a98f6f873ff9d1a25fa41043 (`nix-build nixos/tests/lxd-network.nix` gets stuck on the DHCP)
