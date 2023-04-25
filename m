From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Tue, 25 Apr 2023 14:35:41 +0000
Message-ID: <220616.rc1176614749@nixpkgs.nixlore.dev>
In-Reply-To: <220616.patch.daaec93c08fd@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.patch.daaec93c08fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1176614749
X-GitHub-Login: peterhoeg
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

This looks like a very round-about way of just merging nordVPNBase and nordVPNfhs. Can't you just pull it into a single derivation?
