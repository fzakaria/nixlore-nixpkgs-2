From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r-modules: add GitHub only r packages
Date: Sat, 28 Nov 2020 03:20:46 +0000
Message-ID: <93883.rc531827977@nixpkgs.nixlore.dev>
In-Reply-To: <93883.patch.9406644353ef@nixpkgs.nixlore.dev>
References: <93883@nixpkgs.nixlore.dev> <93883.patch.9406644353ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93883#discussion_r531827977
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/github-packages.nix b/pkgs/development/r-modules/github-packages.nix
> @@ -0,0 +1,11 @@
> +# This file is generated from generate-r-packages.R. DO NOT EDIT.
> +# Execute the following command to update the file.
> +#
> +# Rscript generate-r-packages.R github >new && mv new github-packages.nix

This instruction is incorrect for github so misleading for users.
