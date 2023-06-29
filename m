From: "michaelBelsanti" <michaelBelsanti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin-kde: fix install script
Date: Thu, 29 Jun 2023 13:20:09 +0000
Message-ID: <238473.rc1246611609@nixpkgs.nixlore.dev>
In-Reply-To: <238473.rc1246253109@nixpkgs.nixlore.dev>
References: <238473@nixpkgs.nixlore.dev> <238473.rc1246253109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238473#discussion_r1246611609
X-GitHub-Login: michaelBelsanti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-kde/color.sh b/pkgs/data/themes/catppuccin-kde/color.sh
> @@ -0,0 +1,61 @@
> [...]
> +elif [[ $FLAVOURNAME == "Macchiato" ]]; then
> +    FLAVOUR="2";
> +elif [[ $FLAVOURNAME == "Frappe" ]]; then
> +    FLAVOUR="3";
> +elif [[ $FLAVOURNAME == "Latte" ]]; then
> +    FLAVOUR="4";
> +fi
> +if [[ $FLAVOURNAME == "Mocha" ]]; then

Definitely just a mistake. I did most of this using macros in helix, so I didn't realize I had gone over the same block twice.
