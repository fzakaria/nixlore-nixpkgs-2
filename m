From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Thu, 21 Sep 2023 19:13:12 +0000
Message-ID: <250633.rc1333499347@nixpkgs.nixlore.dev>
In-Reply-To: <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.patch.4c6208810136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1333499347
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/base.nix b/pkgs/applications/science/electronics/horizon-eda/base.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "A free EDA software to develop printed circuit boards";
> +    homepage = "https://horizon-eda.org";
> +    maintainers = with maintainers; [ guserav ];
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +  };

Please move the `meta` block to the bottom of the file
