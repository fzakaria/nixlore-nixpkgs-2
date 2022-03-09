From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init shine, and ocamlPackages.shine
Date: Wed, 09 Mar 2022 23:12:37 +0000
Message-ID: <163225.rc823174376@nixpkgs.nixlore.dev>
In-Reply-To: <163225.rc823024754@nixpkgs.nixlore.dev>
References: <163225@nixpkgs.nixlore.dev> <163225.rc823024754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163225#discussion_r823174376
X-GitHub-Login: D4ndellion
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

Is that really the preference in NixOS? I figured we'd always want to build from the "actual source" and not the processed sources
