From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-sdk: init at 5.21.4
Date: Tue, 18 May 2021 15:23:27 +0000
Message-ID: <123290.rc634492870@nixpkgs.nixlore.dev>
In-Reply-To: <123290.r662234689@nixpkgs.nixlore.dev>
References: <123290@nixpkgs.nixlore.dev> <123290.r662234689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123290#discussion_r634492870
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1040,6 +1040,7 @@ mapAliases ({
>      plasma-integration
>      plasma-nm
>      plasma-pa
> +    plasma-sdk

Please do not add aliases for new packages. Aliases are for backwards compatibility.
