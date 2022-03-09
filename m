From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init shine, and ocamlPackages.shine
Date: Wed, 09 Mar 2022 19:51:24 +0000
Message-ID: <163225.rc823024754@nixpkgs.nixlore.dev>
In-Reply-To: <163225.patch.4e5170416cfc@nixpkgs.nixlore.dev>
References: <163225@nixpkgs.nixlore.dev> <163225.patch.4e5170416cfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163225#discussion_r823024754
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/shine/default.nix b/pkgs/development/libraries/shine/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    owner = "toots";
> +    repo = "shine";
> +    rev = version;
> +    sha256 = "06nwylqqji0i1isdprm2m5qsdj4qiywcgnp69c5b55pnw43f07qg";
> +  };
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +

If you get the sources from the released tarball at <https://github.com/toots/shine/releases/download/3.1.1/shine-3.1.1.tar.gz>, you won’t need the `autoreconfHook`.
