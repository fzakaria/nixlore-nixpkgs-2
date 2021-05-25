From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plocate: init at 1.1.7
Date: Tue, 25 May 2021 14:43:14 +0000
Message-ID: <124259.rc638856030@nixpkgs.nixlore.dev>
In-Reply-To: <124259.rc638043415@nixpkgs.nixlore.dev>
References: <124259@nixpkgs.nixlore.dev> <124259.rc638043415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124259#discussion_r638856030
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25356,6 +25356,8 @@ in
>  
>    mlocate = callPackage ../tools/misc/mlocate { };
>  
> +  plocate = callPackage ../tools/misc/plocate { };

I'm aware which is why I gave the two suggestions, one not involving moving it alphabetically.
Or you can leave it as is :shrug:
