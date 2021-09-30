From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: init at 6.103.3
Date: Thu, 30 Sep 2021 11:27:23 +0000
Message-ID: <139755.rc719312002@nixpkgs.nixlore.dev>
In-Reply-To: <139755.patch.3ac689e0b46f@nixpkgs.nixlore.dev>
References: <139755@nixpkgs.nixlore.dev> <139755.patch.3ac689e0b46f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139755#discussion_r719312002
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lustre-v6/default.nix b/pkgs/development/ocaml-modules/lustre-v6/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    sha512 = "8d452184ee68edda1b5a50717e6a5b13fb21f9204634fc5898280e27a1d79c97a6e7cc04424fc22f34cdd02ed3cc8774dca4f982faf342980b5f9fe0dc1a017d";
> +  };
> +
> +  buildInputs = [
> +    ocaml_extlib
> +    lutils
> +    rdbg
> +  ];

Some (maybe all) of these libraries should be propagated.
