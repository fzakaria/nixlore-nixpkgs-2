From: "maximedenes" <maximedenes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.sel init at 0.4.0
Date: Wed, 16 Aug 2023 09:13:16 +0000
Message-ID: <247479.rc1295612020@nixpkgs.nixlore.dev>
In-Reply-To: <247479.rc1291094389@nixpkgs.nixlore.dev>
References: <247479@nixpkgs.nixlore.dev> <247479.rc1291094389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247479#discussion_r1295612020
X-GitHub-Login: maximedenes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/sel/default.nix b/pkgs/development/ocaml-modules/sel/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    ppx_deriving
> +  ];
> +
> +  meta = {
> +    description = "A simple event library";
> +    homepage = "https://github.com/gares/sel/";
> +    license = lib.licenses.mit;
> +    maintainers = [ lib.maintainers.maximedenes ];

Oops! Is there another possibility? Like a maintenance team for ocaml-modules? Or maintainers like you who can take ownership of these packages? If not, sure, I'll add myself.
