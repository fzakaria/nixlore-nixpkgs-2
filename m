From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nanodbc: init at 2.13.0
Date: Fri, 25 Feb 2022 10:20:05 +0000
Message-ID: <161196.rc814647831@nixpkgs.nixlore.dev>
In-Reply-To: <161196.patch.7543524f9cae@nixpkgs.nixlore.dev>
References: <161196@nixpkgs.nixlore.dev> <161196.patch.7543524f9cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161196#discussion_r814647831
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nanodbc/default.nix b/pkgs/development/libraries/nanodbc/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "1q80p7yv9mcl4hyvnvcjdr70y8nc940ypf368lp97vpqn5yckkgm";
> +  };
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = [ unixODBC ];
> +
> +  cmakeFlags = if (stdenv.hostPlatform.isStatic) then

The `()` are optional
