From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_deriving_cmdliner: init at 0.6.0
Date: Sun, 02 May 2021 07:05:46 +0000
Message-ID: <111641.rc624644223@nixpkgs.nixlore.dev>
In-Reply-To: <111641.rc576613227@nixpkgs.nixlore.dev>
References: <111641@nixpkgs.nixlore.dev> <111641.rc576613227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111641#discussion_r624644223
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

That’s true. Things would be cleaner if the runtime and the ppx were packaged separately (but that’s probably for an other day).
