From: "ehllie" <ehllie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nest-cli: repackage using buildNpmPackage
Date: Wed, 03 May 2023 23:07:15 +0000
Message-ID: <229692.rc1184387975@nixpkgs.nixlore.dev>
In-Reply-To: <229692.rc1184349363@nixpkgs.nixlore.dev>
References: <229692@nixpkgs.nixlore.dev> <229692.rc1184349363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229692#discussion_r1184387975
X-GitHub-Login: ehllie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5438,6 +5438,8 @@ with pkgs;
>  
>    n2n = callPackage ../tools/networking/n2n { };
>  
> +  nest-cli = callPackage ../development/tools/admin/nest-cli { };

I had meant the directory I put it in, just got confused when including it in `all-packages.nix` 😄
