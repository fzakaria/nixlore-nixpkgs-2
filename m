From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Mon, 03 Oct 2022 20:26:14 +0000
Message-ID: <185825.rc986190755@nixpkgs.nixlore.dev>
In-Reply-To: <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.patch.3b6038061197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r986190755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32239,6 +32239,12 @@ with pkgs;
>  
>    freenukum = callPackage ../games/freenukum { };
>  
> +  fteqw = (callPackage ../games/fteqw {  }).fteqw;
> +
> +  fteqw-dedicated = (callPackage ../games/fteqw { }).fteqw-dedicated;
> +
> +  fteqcc = (callPackage ../games/fteqw { }).fteqcc;

We should use callPackages here
