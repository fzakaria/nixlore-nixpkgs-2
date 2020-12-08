From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin-language-server: init at 0.7.0
Date: Tue, 08 Dec 2020 02:10:34 +0000
Message-ID: <105110.rc537978402@nixpkgs.nixlore.dev>
In-Reply-To: <105110.patch.d1567fd2a7ca@nixpkgs.nixlore.dev>
References: <105110@nixpkgs.nixlore.dev> <105110.patch.d1567fd2a7ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105110#discussion_r537978402
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9567,6 +9567,8 @@ julia_15 = callPackage ../development/compilers/julia/1.5.nix {
>  
>    kotlin = callPackage ../development/compilers/kotlin { };
>  
> +  kotlin-language-server = callPackage ../development/tools/kotlin-language-server { };

This does not belong into compilers. Please put it under software development tools or similar.
