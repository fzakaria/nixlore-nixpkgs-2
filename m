From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] frr: init at 7.5.1
Date: Mon, 07 Jun 2021 10:49:52 +0000
Message-ID: <124506.rc646477564@nixpkgs.nixlore.dev>
In-Reply-To: <124506.patch.02d217085c62@nixpkgs.nixlore.dev>
References: <124506@nixpkgs.nixlore.dev> <124506.patch.02d217085c62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124506#discussion_r646477564
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/frr.nix b/nixos/modules/services/networking/frr.nix
> @@ -0,0 +1,186 @@
> [...]
> +
> +with lib;
> +
> +let
> +
> +  cfg = config.services.frr;
> +
> +  services = [ "static" "bgp" "ospf" "ospf6" "rip" "ripng" "isis" "pim" "ldp" "nhrp" "eigrp" "babel" "sharp" "pbr" "bfd" "fabric" ];

We prefer one line per list element, as it improves diffs and reduces merge conflicts. Applies to the all files.
