From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptagon: init at 1.05.00
Date: Thu, 06 Oct 2022 04:22:04 +0000
Message-ID: <194417.rc988537117@nixpkgs.nixlore.dev>
In-Reply-To: <194417.patch.b6409904112c@nixpkgs.nixlore.dev>
References: <194417@nixpkgs.nixlore.dev> <194417.patch.b6409904112c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194417#discussion_r988537117
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/heptagon/default.nix b/pkgs/development/compilers/heptagon/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    camlp4
> +    ocamlbuild
> +  ];
> +
> +  propagatedBuildInputs = with ocamlPackages; [
> +    lablgtk
> +    ocamlgraph
> +  ];

Why are those libraries propagated?
