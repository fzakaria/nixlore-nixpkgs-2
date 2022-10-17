From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.class_group_vdf: init at 0.0.4
Date: Mon, 17 Oct 2022 09:33:22 +0000
Message-ID: <196366.rc996831639@nixpkgs.nixlore.dev>
In-Reply-To: <196366.patch.1b00242e68fd@nixpkgs.nixlore.dev>
References: <196366@nixpkgs.nixlore.dev> <196366.patch.1b00242e68fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196366#discussion_r996831639
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/class_group_vdf/default.nix b/pkgs/development/ocaml-modules/class_group_vdf/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  doCheck = true;
> +
> +  meta = {
> +    description = "Verifiable Delay Functions bindings to Chia's VDF";
> +    license = lib.licenses.mit;
> +    platforms = ocaml.meta.platforms;

Same comment as for the other PR :-)
