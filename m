From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fteqw: init at unstable-2022-08-09
Date: Tue, 04 Oct 2022 21:51:06 +0000
Message-ID: <185825.rc987360030@nixpkgs.nixlore.dev>
In-Reply-To: <185825.rc986190755@nixpkgs.nixlore.dev>
References: <185825@nixpkgs.nixlore.dev> <185825.rc986190755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185825#discussion_r987360030
X-GitHub-Login: necrophcodr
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

Implemented this too.
