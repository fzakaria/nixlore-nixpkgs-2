From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eslint_d: repackage using buildNpmPackage
Date: Fri, 26 May 2023 09:08:18 +0000
Message-ID: <234166.rc1206468099@nixpkgs.nixlore.dev>
In-Reply-To: <234166.patch.89250966ad7a@nixpkgs.nixlore.dev>
References: <234166@nixpkgs.nixlore.dev> <234166.patch.89250966ad7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234166#discussion_r1206468099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -44,4 +44,5 @@ mapAliases {
>    "@nestjs/cli" = pkgs.nest-cli; # Added 2023-05-06
>    manta = pkgs.node-manta; # Added 2023-05-06
>    triton = pkgs.triton; # Added 2023-05-06
> +  eslint_d = pkgs.eslint_d;

```suggestion
  eslint_d = pkgs.eslint_d; # Added 2023-05-26
```
also we should sort the entry :)
