From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk11: 11.0.8+10 -> 11.0.8-ga
Date: Tue, 11 Aug 2020 21:10:31 +0000
Message-ID: <95123.rc468866874@nixpkgs.nixlore.dev>
In-Reply-To: <95123.patch.dc3f7f059873@nixpkgs.nixlore.dev>
References: <95123@nixpkgs.nixlore.dev> <95123.patch.dc3f7f059873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95123#discussion_r468866874
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/11.nix b/pkgs/development/compilers/openjdk/11.nix
> @@ -10,17 +10,16 @@
>  
>  let
>    major = "11";
> -  minor = "0";
> -  update = "8";
> -  build = "10";
> +  update = ".0.8";

Why not leave the minor as is?
