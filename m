From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] proj: 7.2.1 -> 8.1.1
Date: Mon, 20 Sep 2021 09:15:37 +0000
Message-ID: <138479.rc711998928@nixpkgs.nixlore.dev>
In-Reply-To: <138479.rc711701469@nixpkgs.nixlore.dev>
References: <138479@nixpkgs.nixlore.dev> <138479.rc711701469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138479#discussion_r711998928
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18447,6 +18447,8 @@ with pkgs;
>  
>    proj = callPackage ../development/libraries/proj { };
>  
> +  proj7 = callPackage ../development/libraries/proj/7.nix { };

I think it should be called ``proj_7`` and it is fine to use the absolute path. This should also e more performant.
