From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Tue, 17 Oct 2023 20:38:33 +0000
Message-ID: <250633.rc1362740124@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1362740124
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/base.nix b/pkgs/applications/science/electronics/horizon-eda/base.nix
> @@ -0,0 +1,58 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  meta = with lib; {
> +    description = "A free EDA software to develop printed circuit boards";
> +    homepage = "https://horizon-eda.org";
> +    maintainers = with maintainers; [ guserav jue89 ];
> +    license = licenses.gpl3;

`gpl3Only` or `gpl3Plus`?
