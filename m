From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bedops: init 2.4.39
Date: Thu, 07 Jan 2021 13:41:49 +0000
Message-ID: <108433.rc553333144@nixpkgs.nixlore.dev>
In-Reply-To: <108433.rc551660759@nixpkgs.nixlore.dev>
References: <108433@nixpkgs.nixlore.dev> <108433.rc551660759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108433#discussion_r553333144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bedops/default.nix b/pkgs/applications/science/biology/bedops/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs = [ zlib bzip2 jansson ];
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  preConfigure = ''
> +    # We use nixpkgs versions of these libraries
> +    rm -rf third-party
> +    sed -i '/^LIBS/d' system.mk/*

Yeah thats okay.
