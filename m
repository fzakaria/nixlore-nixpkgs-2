From: "pogoba" <pogoba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] map: init at 0.1.1
Date: Mon, 06 Jun 2022 16:58:09 +0000
Message-ID: <176552.rc890349021@nixpkgs.nixlore.dev>
In-Reply-To: <176552.rc890329669@nixpkgs.nixlore.dev>
References: <176552@nixpkgs.nixlore.dev> <176552.rc890329669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176552#discussion_r890349021
X-GitHub-Login: pogoba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -2980,6 +2980,8 @@ with pkgs;
>  
>    clac = callPackage ../tools/misc/clac {};
>  
> +  map_cmd = callPackage ../tools/misc/map_cmd {};

map-cmd sounds good
