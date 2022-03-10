From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init shine, and ocamlPackages.shine
Date: Thu, 10 Mar 2022 10:42:35 +0000
Message-ID: <163225.rc823584723@nixpkgs.nixlore.dev>
In-Reply-To: <163225.rc823024754@nixpkgs.nixlore.dev>
References: <163225@nixpkgs.nixlore.dev> <163225.rc823024754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163225#discussion_r823584723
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

I don’t know.
