From: "cfhammill" <cfhammill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Sat, 11 Dec 2021 04:42:14 +0000
Message-ID: <95831.rc767088483@nixpkgs.nixlore.dev>
In-Reply-To: <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev> <95831.patch.fd51177e5c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#discussion_r767088483
X-GitHub-Login: cfhammill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/rstudio/default.nix b/pkgs/applications/editors/rstudio/default.nix
> @@ -61,149 +64,161 @@ let
> [...]
> +
> +    buildInputs = [
> +      boost
> +      zlib
> +      openssl
> +      R
> +      qtbase
> +      qtxmlpatterns

the qt inputs probably aren't needed in server mode, should these be made optional as well?
