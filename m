From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnutls: remove Guile bindings, guile-gnutls: init at 3.7.11
Date: Mon, 24 Apr 2023 09:50:31 +0000
Message-ID: <227463.rc1175047885@nixpkgs.nixlore.dev>
In-Reply-To: <227463.rc1174460583@nixpkgs.nixlore.dev>
References: <227463@nixpkgs.nixlore.dev> <227463.rc1174460583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227463#discussion_r1175047885
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gnutls/default.nix b/pkgs/development/guile-modules/guile-gnutls/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "guile-gnutls";
> +  version = "3.7.11";
> +
> +  src = fetchurl {
> +    url = "mirror://gnu/gnutls/${pname}-${version}.tar.gz";

Done.
