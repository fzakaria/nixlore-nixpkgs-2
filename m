From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unxip: init at 2.1
Date: Wed, 14 Jun 2023 13:58:45 +0000
Message-ID: <230390.rc1229669021@nixpkgs.nixlore.dev>
In-Reply-To: <230390.patch.3ae79ec57b00@nixpkgs.nixlore.dev>
References: <230390@nixpkgs.nixlore.dev> <230390.patch.3ae79ec57b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230390#discussion_r1229669021
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13989,6 +13989,10 @@ with pkgs;
>  
>    unshield = callPackage ../tools/archivers/unshield { };
>  
> +  unxip = swiftPackages.callPackage ../tools/archivers/unxip {

This should go to os-specific darwin
