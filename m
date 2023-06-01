From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure: Pass function to mkDerivation, remove rec
Date: Thu, 01 Jun 2023 20:38:13 +0000
Message-ID: <234774.rc1213655335@nixpkgs.nixlore.dev>
In-Reply-To: <234774.patch.b3a01329703d@nixpkgs.nixlore.dev>
References: <234774@nixpkgs.nixlore.dev> <234774.patch.b3a01329703d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234774#discussion_r1213655335
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/clojure/default.nix b/pkgs/development/interpreters/clojure/default.nix
> @@ -1,13 +1,13 @@
> [...]
> +  version = "1.11.1.1342";
>  
>    src = fetchurl {
>      # https://clojure.org/releases/tools
> -    url = "https://download.clojure.org/install/clojure-tools-${version}.tar.gz";
> -    sha256 = "sha256-X4uvzyS9FIrJvL5gqOe4CTye2OuODzhxmXcOOPDkDOY=";
> +    url = "https://download.clojure.org/install/clojure-tools-${finalAttrs.version}.tar.gz";
> +    sha256 = "sha256-obxgp7etdCI+jikoGcppmI2pyIdH6In2n870wQJlRY4=";

Please use `hash` instead of `sha256`.
