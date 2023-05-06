From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.{triton,manta}: repackage using buildNpmPackage
Date: Sat, 06 May 2023 13:45:00 +0000
Message-ID: <230158.rc1186699722@nixpkgs.nixlore.dev>
In-Reply-To: <230158.patch.91158208e405@nixpkgs.nixlore.dev>
References: <230158@nixpkgs.nixlore.dev> <230158.patch.91158208e405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230158#discussion_r1186699722
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -35,4 +35,6 @@ in
>  
>  mapAliases ({
>    "@githubnext/github-copilot-cli" = pkgs.github-copilot-cli; # Added 2023-05-02
> +  "manta" = pkgs.node-manta; # Added 2023-05-06
> +  "triton" = pkgs.triton; # Added 2023-05-06

```suggestion
  manta = pkgs.node-manta; # Added 2023-05-06
  triton = pkgs.triton; # Added 2023-05-06
```
