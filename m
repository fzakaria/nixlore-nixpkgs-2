From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] paperless-ng: init at 1.4.5
Date: Sat, 05 Jun 2021 22:55:43 +0000
Message-ID: <123046.rc646045584@nixpkgs.nixlore.dev>
In-Reply-To: <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
References: <123046@nixpkgs.nixlore.dev> <123046.patch.6e1421013a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123046#discussion_r646045584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7606,7 +7606,7 @@ in
>  
>    pamtester = callPackage ../tools/security/pamtester { };
>  
> -  paperless = callPackage ../applications/office/paperless { };
> +  paperless-ng = callPackage ../applications/office/paperless-ng { };

This needs an entry in aliases.nix.
