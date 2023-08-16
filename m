From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docutils: 0.19 -> 0.20.1
Date: Wed, 16 Aug 2023 16:44:06 +0000
Message-ID: <249518.rc1296178718@nixpkgs.nixlore.dev>
In-Reply-To: <249518.patch.2312861130ec@nixpkgs.nixlore.dev>
References: <249518@nixpkgs.nixlore.dev> <249518.patch.2312861130ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249518#discussion_r1296178718
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -19004,7 +19004,15 @@ with pkgs;
>  
>    doclifter = callPackage ../development/tools/misc/doclifter { };
>  
> -  docutils = with python3Packages; toPythonApplication docutils;
> +  docutils = with python3Packages; toPythonApplication (

Is this temporary?
