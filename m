From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openipmi: add new package
Date: Wed, 04 Aug 2021 13:34:25 +0000
Message-ID: <132598.rc682620928@nixpkgs.nixlore.dev>
In-Reply-To: <132598.patch.5f67fc8e69be@nixpkgs.nixlore.dev>
References: <132598@nixpkgs.nixlore.dev> <132598.patch.5f67fc8e69be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132598#discussion_r682620928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/openipmi/default.nix b/pkgs/tools/system/openipmi/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "mirror://sourceforge/openipmi/${pname}-${version}.tar.gz";
> +    sha256 = "05wpkn74nxqp5p6sa2yaf2ajrh8b0gfkb7y4r86lnigz4rvz6lkh";
> +  };
> +
> +  buildInputs = [ popt python ncurses readline ];
> +  outputs = [ "dev" "bin" "out" "man" ];

Does it make sense to split the library? We have no consumers atm.
