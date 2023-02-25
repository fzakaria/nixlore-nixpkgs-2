From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sing-geoip: init at 20230112
Date: Sat, 25 Feb 2023 06:22:59 +0000
Message-ID: <217181.rc1117875084@nixpkgs.nixlore.dev>
In-Reply-To: <217181.rc1111352191@nixpkgs.nixlore.dev>
References: <217181@nixpkgs.nixlore.dev> <217181.rc1111352191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217181#discussion_r1117875084
X-GitHub-Login: linsui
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

Let's postpone this issue?
