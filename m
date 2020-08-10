From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molotov: init at 4.2.2
Date: Mon, 10 Aug 2020 21:48:15 +0000
Message-ID: <92884.rc468204878@nixpkgs.nixlore.dev>
In-Reply-To: <92884.patch.9de7e198da7f@nixpkgs.nixlore.dev>
References: <92884@nixpkgs.nixlore.dev> <92884.patch.9de7e198da7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92884#discussion_r468204878
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5340,6 +5340,8 @@ in
>  
>    molly-guard = callPackage ../os-specific/linux/molly-guard { };
>  
> +  molotov = callPackage ../applications/molotov {};

Why not in applications/video ?
