From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sssd: 2.6.0 -> 2.6.1, fix broken build
Date: Tue, 14 Dec 2021 10:07:31 +0000
Message-ID: <150508.rc768502298@nixpkgs.nixlore.dev>
In-Reply-To: <150508.patch.580952d78734@nixpkgs.nixlore.dev>
References: <150508@nixpkgs.nixlore.dev> <150508.patch.580952d78734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150508#discussion_r768502298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10594,7 +10594,7 @@ with pkgs;
>  
>    sssd = callPackage ../os-specific/linux/sssd {
>      inherit (perlPackages) Po4a;
> -    inherit (python27Packages) ldap;
> +    inherit (python3Packages) ldap python;

Why not use python3 and python3.pkgs.ldap?
