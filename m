From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grandperspective: init at 3.0.1
Date: Tue, 21 Feb 2023 09:27:03 +0000
Message-ID: <210886.rc1112792226@nixpkgs.nixlore.dev>
In-Reply-To: <210886.patch.bc5d5b3dd067@nixpkgs.nixlore.dev>
References: <210886@nixpkgs.nixlore.dev> <210886.patch.bc5d5b3dd067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210886#discussion_r1112792226
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29968,6 +29968,8 @@ with pkgs;
>          pythonPackages = python3Packages;
>    };
>  
> +  grandperspective = callPackage ../applications/misc/grandperspective { };

This should maybe go to the os-specific directory for darwin
