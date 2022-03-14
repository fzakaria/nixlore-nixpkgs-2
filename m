From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Mon, 14 Mar 2022 23:55:45 +0000
Message-ID: <154764.rc826470517@nixpkgs.nixlore.dev>
In-Reply-To: <154764.patch.69ec03d112f9@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.patch.69ec03d112f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r826470517
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33594,7 +33594,9 @@ with pkgs;
>  
>    pgmanage = callPackage ../applications/misc/pgmanage { };
>  
> -  pgadmin = callPackage ../applications/misc/pgadmin {
> +  pgadmin4 = callPackage ../tools/admin/pgadmin { };
> +
> +  pgadmin3 = callPackage ../tools/admin/pgadmin/3.nix {

I know this is already merged, but what were the reasons for keeping `pgadmin3` around?
