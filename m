From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2raya: init at 2.0.0
Date: Thu, 08 Dec 2022 09:38:24 +0000
Message-ID: <204807.rc1043128964@nixpkgs.nixlore.dev>
In-Reply-To: <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
References: <204807@nixpkgs.nixlore.dev> <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204807#discussion_r1043128964
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +        paths = [ v2ray-geoip v2ray-domain-list-community ];
> +      }}/share
> +  '';
> +  meta = with lib; {
> +    description = "A Linux web GUI client of Project V which supports V2Ray, Xray, SS, SSR, Trojan and Pingtunnel";
> +    homepage = "https://github.com/v2rayA/v2rayA";
> +    mainProgram = "v2rayA";
> +    license = licenses.agpl3Only;

```suggestion
    license = licenses.agpl3Only;
    platforms = platforms.linux;
```
