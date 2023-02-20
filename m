From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip: init at 20230112
Date: Mon, 20 Feb 2023 00:15:05 +0000
Message-ID: <217181.rc1111352191@nixpkgs.nixlore.dev>
In-Reply-To: <217181@nixpkgs.nixlore.dev>
References: <217181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217181#discussion_r1111352191
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/clash-geoip/default.nix b/pkgs/data/misc/clash-geoip/default.nix
> @@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation rec {
>    meta = with lib; {
>      description = "A GeoLite2 data created by MaxMind";
>      homepage = "https://github.com/Dreamacro/maxmind-geoip";
> -    license = licenses.unfree;
> +    license = licenses.cc-by-sa-40;

I don't think it actually is cc-by-sa-40, but a custom (in many senses, nonfree) license, https://www.maxmind.com/en/geolite2/eula
