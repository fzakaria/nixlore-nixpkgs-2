From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns-admin: 0.2.3 -> 0.2.4
Date: Fri, 17 Dec 2021 22:55:36 +0000
Message-ID: <151116.rc771733423@nixpkgs.nixlore.dev>
In-Reply-To: <151116.patch.b224518f5993@nixpkgs.nixlore.dev>
References: <151116@nixpkgs.nixlore.dev> <151116.patch.b224518f5993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151116#discussion_r771733423
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/powerdns-admin/default.nix b/pkgs/applications/networking/powerdns-admin/default.nix
> @@ -125,6 +125,6 @@ in stdenv.mkDerivation rec {
>      description = "A PowerDNS web interface with advanced features";
>      homepage = "https://github.com/ngoduykhanh/PowerDNS-Admin";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ zhaofengli ];
> +    maintainers = with maintainers; [ flakebi zhaofengli ];

This probably needs to be a capital **F**lakebi (I guess nix is case-sensitive?)
