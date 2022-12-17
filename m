From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clash-geoip: 20220912 -> 20221212
Date: Sat, 17 Dec 2022 10:00:34 +0000
Message-ID: <205275.rc1051378182@nixpkgs.nixlore.dev>
In-Reply-To: <205275.rc1051367890@nixpkgs.nixlore.dev>
References: <205275@nixpkgs.nixlore.dev> <205275.rc1051367890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205275#discussion_r1051378182
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/clash-geoip/default.nix b/pkgs/data/misc/clash-geoip/default.nix
> @@ -1,23 +1,25 @@
> [...]
>      runHook preInstall
>      mkdir -p $out/etc/clash
> -    install -Dm 0644 $data -D $out/etc/clash/Country.mmdb
> +    install -Dm 0644 $src -D $out/etc/clash/Country.mmdb
>      runHook postInstall
>    '';
>  
> +  passthru.updateScript = ./update.sh;

I fixed it, thanks
