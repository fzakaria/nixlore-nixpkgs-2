From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Guile: init at 3.0
Date: Wed, 29 Sep 2021 15:38:23 +0000
Message-ID: <139858.rc718647083@nixpkgs.nixlore.dev>
In-Reply-To: <139858.rc718414977@nixpkgs.nixlore.dev>
References: <139858@nixpkgs.nixlore.dev> <139858.rc718414977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139858#discussion_r718647083
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/1.8.nix b/pkgs/development/interpreters/guile/1.8.nix
> @@ -1,32 +1,51 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "guile-1.8.8";
> +  pname = "guile";
> +  version = "1.8.8";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/guile/${name}.tar.gz";
> +    url = "mirror://gnu/${pname}/${pname}-${version}.tar.gz";

Not even `${pname}-${version}.tgz`?
