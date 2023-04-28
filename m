From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Fri, 28 Apr 2023 05:46:54 +0000
Message-ID: <220616.rc1179952278@nixpkgs.nixlore.dev>
In-Reply-To: <220616.rc1176614749@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.rc1176614749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1179952278
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nordvpn/default.nix b/pkgs/applications/networking/nordvpn/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +        libxml2
> +        libidn2
> +        zlib
> +        wireguard-tools
> +      ];
> +  };
> +
> +in stdenv.mkDerivation {

This derivation is based of [the ExpressVPN derivation](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/networking/expressvpn/default.nix), which uses the same pattern. How can they be merged together?
