From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-gcrypt: init at 0.2.1
Date: Fri, 18 Jun 2021 12:44:10 +0000
Message-ID: <126645.rc654398760@nixpkgs.nixlore.dev>
In-Reply-To: <126645.rc650403145@nixpkgs.nixlore.dev>
References: <126645@nixpkgs.nixlore.dev> <126645.rc650403145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126645#discussion_r654398760
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook pkgconfig texinfo
> +  ];
> +  buildInputs = [
> +    guile
> +  ];
> +  propagatedBuildInputs = [
> +    libgcrypt

I believe it is required.
