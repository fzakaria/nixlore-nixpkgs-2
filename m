From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocaml-lsp update to 1.12
Date: Sun, 17 Jul 2022 19:15:21 +0000
Message-ID: <181873.rc922884193@nixpkgs.nixlore.dev>
In-Reply-To: <181873.rc922882864@nixpkgs.nixlore.dev>
References: <181873@nixpkgs.nixlore.dev> <181873.rc922882864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181873#discussion_r922884193
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/chrome-trace/default.nix b/pkgs/development/ocaml-modules/chrome-trace/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  preBuild = ''
> +    rm -r vendor/csexp
> +  '';
> +
> +  meta = with lib; {
> +    description = "Chrome trace event generation library";
> +    inherit (dune_3.meta) homepage;
> +    maintainers = with lib.maintainers; [ ];

it's copy-pasta from dune-site, let me remove it
