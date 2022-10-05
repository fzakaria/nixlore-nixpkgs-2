From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptagon: init at 1.05.00
Date: Wed, 05 Oct 2022 21:44:36 +0000
Message-ID: <194417.rc988380085@nixpkgs.nixlore.dev>
In-Reply-To: <194417.rc988375961@nixpkgs.nixlore.dev>
References: <194417@nixpkgs.nixlore.dev> <194417.rc988375961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194417#discussion_r988380085
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/heptagon/default.nix b/pkgs/development/compilers/heptagon/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    ocamlbuild
> +  ];
> +
> +  propagatedBuildInputs = with ocamlPackages; [
> +    lablgtk
> +    ocamlgraph
> +  ];
> +

Also the fact that these files are in `lib` and not in something like `share` also bugs me a bit :)
