From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.{triton,manta}: repackage using buildNpmPackage
Date: Mon, 08 May 2023 10:21:20 +0000
Message-ID: <230158.rc1187280227@nixpkgs.nixlore.dev>
In-Reply-To: <230158.patch.91158208e405@nixpkgs.nixlore.dev>
References: <230158@nixpkgs.nixlore.dev> <230158.patch.91158208e405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230158#discussion_r1187280227
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -37,4 +37,5 @@ mapAliases {
>    "@antora/cli" = pkgs.antora;
>    "@githubnext/github-copilot-cli" = pkgs.github-copilot-cli; # Added 2023-05-02
>    "@nestjs/cli" = pkgs.nest-cli;
> +  trito = pkgs.triton; # Added 2023-05-06

I missed this typo: `trito` -> `triton`
