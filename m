From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comby: init at 1.5.1
Date: Wed, 02 Jun 2021 20:44:07 +0000
Message-ID: <123986.rc644307346@nixpkgs.nixlore.dev>
In-Reply-To: <123986.rc644002834@nixpkgs.nixlore.dev>
References: <123986@nixpkgs.nixlore.dev> <123986.rc644002834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123986#discussion_r644307346
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/comby/default.nix b/pkgs/development/tools/comby/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +      ] ++ extraNativeInputs;
> +
> +      buildInputs = [
> +        ocamlPackages.core
> +        ocamlPackages.ocaml_pcre
> +        ocamlPackages.mparser
> +        ocamlPackages.mparser-pcre
> +      ] ++ extraBuildInputs;

Moved to the common dependencies.
