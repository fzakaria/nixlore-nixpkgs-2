From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipses: 2023-03 -> 2023-06
Date: Mon, 07 Aug 2023 02:48:24 +0000
Message-ID: <246202.rc1285331059@nixpkgs.nixlore.dev>
In-Reply-To: <246202.rc1280659378@nixpkgs.nixlore.dev>
References: <246202@nixpkgs.nixlore.dev> <246202.rc1280659378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246202#discussion_r1285331059
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/update.sh b/pkgs/applications/editors/eclipse/update.sh
> @@ -0,0 +1,78 @@
> [...]
> +    month = "03";
> +elif [[ "$buildmonth" == "05" || "$buildmonth" == "07" ]]; then
> +    month = "06";
> +elif [[ "$buildmonth" == "08" || "$buildmonth" == "10" ]]; then
> +    month = "09";
> +elif [[ "$buildmonth" == "11" || "$buildmonth" == "01" ]]; then
> +    month = "12";
> +fi

thank you, I always forget bash has case statements :)
