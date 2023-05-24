From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thelounge: fix build
Date: Wed, 24 May 2023 09:33:53 +0000
Message-ID: <233511.rc1203793501@nixpkgs.nixlore.dev>
In-Reply-To: <233511.patch.6347aba26aa8@nixpkgs.nixlore.dev>
References: <233511@nixpkgs.nixlore.dev> <233511.patch.6347aba26aa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233511#discussion_r1203793501
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/aliases.nix b/pkgs/development/node-packages/aliases.nix
> @@ -44,4 +44,5 @@ mapAliases {
>    "@nestjs/cli" = pkgs.nest-cli; # Added 2023-05-06
>    manta = pkgs.node-manta; # Added 2023-05-06
>    triton = pkgs.triton; # Added 2023-05-06
> +  thelounge = pkgs.thelounge; # Added 2023-05-22

```suggestion
  thelounge = pkgs.thelounge; # Added 2023-05-22
  triton = pkgs.triton; # Added 2023-05-06
```
nit
