From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfold: 4.0.0 -> 4.0.1
Date: Fri, 08 Jul 2022 16:58:16 +0000
Message-ID: <180546.rc916994007@nixpkgs.nixlore.dev>
In-Reply-To: <180546.rc916984489@nixpkgs.nixlore.dev>
References: <180546@nixpkgs.nixlore.dev> <180546.rc916984489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180546#discussion_r916994007
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/gfold/default.nix b/pkgs/applications/version-management/git-and-tools/gfold/default.nix
> @@ -35,8 +32,7 @@ rustPlatform.buildRustPackage {
>    };
>  
>    meta = with lib; {
> -    description =
> -      "CLI tool to help keep track of your Git repositories, written in Rust";
> +    description = "CLI tool for tracking Git repositories";

This is certainly not a problem if you don't want to change it. No worry.
