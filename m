From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngpaste: init at 0.2.3
Date: Thu, 16 Jun 2022 23:11:17 +0000
Message-ID: <161288.rc899633123@nixpkgs.nixlore.dev>
In-Reply-To: <161288.r1009834218@nixpkgs.nixlore.dev>
References: <161288@nixpkgs.nixlore.dev> <161288.r1009834218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161288#discussion_r899633123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngpaste/default.nix b/pkgs/tools/graphics/pngpaste/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    changelog =
> +      "https://github.com/jcsalterego/pngpaste/raw/${version}/CHANGELOG.md";
> +    platforms = platforms.darwin;
> +    license = licenses.bsd2;
> +    maintainers = with maintainers; [ samw ];
> +  };
> +}
> +

One new line to much here.
