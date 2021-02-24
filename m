From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.2 -> 2.3.1
Date: Wed, 24 Feb 2021 16:56:17 +0000
Message-ID: <103844.rc582130706@nixpkgs.nixlore.dev>
In-Reply-To: <103844.rc581345436@nixpkgs.nixlore.dev>
References: <103844@nixpkgs.nixlore.dev> <103844.rc581345436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103844#discussion_r582130706
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/onionshare/fix-paths.patch b/pkgs/applications/networking/onionshare/fix-paths.patch
> @@ -72,63 +35,6 @@ index 3373462..7fd245b 100644
>  +        tor_geo_ip_file_path = "@geoip@/share/tor/geoip"
>  +        tor_geo_ipv6_file_path = "@geoip@/share/tor/geoip6"
>  +        obfs4proxy_file_path = "@obfs4@/bin/obfs4proxy"
> -
> +

That broke the build, patch format is like that
