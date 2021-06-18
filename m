From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-gcrypt: init at 0.2.1
Date: Fri, 18 Jun 2021 13:22:39 +0000
Message-ID: <126645.rc654424706@nixpkgs.nixlore.dev>
In-Reply-To: <126645.rc654424103@nixpkgs.nixlore.dev>
References: <126645@nixpkgs.nixlore.dev> <126645.rc654424103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126645#discussion_r654424706
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gcrypt/default.nix b/pkgs/development/guile-modules/guile-gcrypt/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "guile-gcrypt";
> +  version = "0.2.1";
> +
> +  # src = fetchurl {
> +  #   url = "https://notabug.org/cwebber/${pname}/archive/v${version}.tar.gz";
> +  #   sha256 = "1qj1yw0kman984x584jjjxnjdhm0pwgp09iyn3b5rqajx7svpqcd";
> +  # };

Oops.
