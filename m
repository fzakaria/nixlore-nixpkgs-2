From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Tue, 15 Mar 2022 19:01:49 +0000
Message-ID: <154764.rc827319622@nixpkgs.nixlore.dev>
In-Reply-To: <154764.rc826470517@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.rc826470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r827319622
X-GitHub-Login: SuperSandro2000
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

I am for removing it with a release note, too.
