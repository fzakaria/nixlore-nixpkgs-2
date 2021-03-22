From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk/darwin: move version out of name
Date: Mon, 22 Mar 2021 11:53:15 +0000
Message-ID: <117214.rc598648513@nixpkgs.nixlore.dev>
In-Reply-To: <117214.rc598647925@nixpkgs.nixlore.dev>
References: <117214@nixpkgs.nixlore.dev> <117214.rc598647925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117214#discussion_r598648513
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/darwin/default.nix b/pkgs/development/compilers/openjdk/darwin/default.nix
> @@ -7,10 +7,11 @@ let
> [...]
>    jdk = stdenv.mkDerivation rec {
> -    name = "zulu15.28.51-ca-jdk15.0.1";
> +    pname = "zulu15.28.51-ca-jdk";
> +    version = "15.0.1";
>  
>      src = fetchurl {
> -      url = "https://cdn.azul.com/zulu/bin/${name}-macosx_x64.tar.gz";
> +      url = "https://cdn.azul.com/zulu/bin/${pname}-${version}-macosx_x64.tar.gz";

Thanks.
