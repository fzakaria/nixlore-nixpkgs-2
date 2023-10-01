From: "jue89" <jue89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.horizon-eda: init at 2.5.0
Date: Sun, 01 Oct 2023 18:20:46 +0000
Message-ID: <250633.rc1342170177@nixpkgs.nixlore.dev>
In-Reply-To: <250633.rc1333499347@nixpkgs.nixlore.dev>
References: <250633@nixpkgs.nixlore.dev> <250633.rc1333499347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250633#discussion_r1342170177
X-GitHub-Login: jue89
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

Done.
