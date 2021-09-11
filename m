From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nimpackages / buildNimPackage
Date: Sat, 11 Sep 2021 10:35:50 +0000
Message-ID: <136489.rc706596000@nixpkgs.nixlore.dev>
In-Reply-To: <136489.patch.35de51aa26aa@nixpkgs.nixlore.dev>
References: <136489@nixpkgs.nixlore.dev> <136489.patch.35de51aa26aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136489#discussion_r706596000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -72,6 +72,12 @@
>    - nixos/**/*
>    - pkgs/os-specific/linux/nixos-rebuild/**/*
>  
> +"6.topic: nim":
> +  - doc/languages-frameworks/nim.section.md
> +  - pkgs/development/compilers/nim/*
> +  - pkgs/development/nim-packages/**/*
> +  - pkgs/top-level/nim-packages.nix

Please keep in mind that the github action will remove the nim label from all other paths.
