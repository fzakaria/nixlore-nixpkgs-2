From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plocate: init at 1.1.7
Date: Tue, 22 Jun 2021 00:24:18 +0000
Message-ID: <124259.rc655790747@nixpkgs.nixlore.dev>
In-Reply-To: <124259.rc638043415@nixpkgs.nixlore.dev>
References: <124259@nixpkgs.nixlore.dev> <124259.rc638043415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124259#discussion_r655790747
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25356,6 +25356,8 @@ in
>  
>    mlocate = callPackage ../tools/misc/mlocate { };
>  
> +  plocate = callPackage ../tools/misc/plocate { };

all-packages is not sorted at all. In the grandscheme of things this is irrelevant.
