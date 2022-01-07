From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graphite-gtk-theme: init at unstable-2022-01-04
Date: Fri, 07 Jan 2022 17:18:43 +0000
Message-ID: <153497.rc780409657@nixpkgs.nixlore.dev>
In-Reply-To: <153497.rc780321904@nixpkgs.nixlore.dev>
References: <153497@nixpkgs.nixlore.dev> <153497.rc780321904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153497#discussion_r780409657
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/graphite/default.nix b/pkgs/data/themes/graphite/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +          lib.generators.toPretty {} xs}, but contains: ${
> +            lib.generators.toPretty {} unexpected}";
> +
> +in
> +assert assertSubListOf "theme variants" themeVariants [ "default" "purple" "pink" "red" "orange" "yellow" "green" "teal" "blue" "all" ];
> +assert assertSubListOf "color variants" colorVariants [ "standard" "light" "dark" ];
> +assert assertSubListOf "size variants" sizeVariants [ "standard" "compact" ];
> +assert assertSubListOf "tweaks" tweaks [ "nord" "black" "midblack" "rimless" "normal" ];

Done.
