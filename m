From: "s1341" <s1341@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kasmweb: 1.12.0 -> 1.15.0
Date: Wed, 21 Aug 2024 13:52:03 +0000
Message-ID: <246777.rc1725095686@nixpkgs.nixlore.dev>
In-Reply-To: <246777.rc1724709123@nixpkgs.nixlore.dev>
References: <246777@nixpkgs.nixlore.dev> <246777.rc1724709123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246777#discussion_r1725095686
X-GitHub-Login: s1341
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh b/nixos/modules/services/web-apps/kasmweb/initialize_kasmweb.sh
> @@ -118,9 +113,9 @@ sed -i -e "s/GUACTOKEN/@defaultGuacToken@/g" \
>      -e "s/APIHOSTNAME/proxy/g" \
>      @datastorePath@/conf/app/kasmguac.app.config.yaml
>  
> -sed -i -e "s/GUACTOKEN/@defaultGuacToken@/g" \
> -    -e "s/APIHOSTNAME/proxy/g" \
> -    @datastorePath@/conf/database/seed_data/default_connection_proxies.yaml
> +# sed -i -e "s/GUACTOKEN/@defaultGuacToken@/g" \

woops. Resolved.
