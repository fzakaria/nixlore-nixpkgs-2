From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 00:36:27 +0000
Message-ID: <160960.rc810553182@nixpkgs.nixlore.dev>
In-Reply-To: <160960.rc810549692@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.rc810549692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810553182
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31052,6 +31052,8 @@ with pkgs;
>  
>    mrrescue = callPackage ../games/mrrescue { };
>  
> +  multimc = callPackage ../games/multimc { };

Package has been renamed to `multimc-bin`.
