From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Migrate py37 programs to py3
Date: Mon, 23 Nov 2020 23:33:35 +0000
Message-ID: <103742.rc529064698@nixpkgs.nixlore.dev>
In-Reply-To: <103742.patch.a8ca3e505962@nixpkgs.nixlore.dev>
References: <103742@nixpkgs.nixlore.dev> <103742.patch.a8ca3e505962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103742#discussion_r529064698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2490,7 +2490,7 @@ in
>  
>    psstop = callPackage ../tools/system/psstop { };
>  
> -  precice = callPackage ../development/libraries/precice { python3 = python37; };
> +  precice = callPackage ../development/libraries/precice { python3 = python3; };

This is redundant.
