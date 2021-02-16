From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Tue, 16 Feb 2021 07:56:33 +0000
Message-ID: <111641.rc576613227@nixpkgs.nixlore.dev>
In-Reply-To: <111641.patch.d1503a8c401a@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev> <111641.patch.d1503a8c401a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#discussion_r576613227
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix b/pkgs/development/ocaml-modules/ppx_deriving_cmdliner/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    ppxfind
> +  ];
> +
> +  propagatedBuildInputs = [
> +    cmdliner
> +    ppx_deriving
> +    ppx_tools
> +    ppxlib

ppx_tools and ppxlib need not be propagated.
