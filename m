From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swaytools: 0.1.0 -> 0.1.1
Date: Mon, 25 Apr 2022 17:18:43 +0000
Message-ID: <170293.rc857856974@nixpkgs.nixlore.dev>
In-Reply-To: <170293.patch.c6ecf3733804@nixpkgs.nixlore.dev>
References: <170293@nixpkgs.nixlore.dev> <170293.patch.c6ecf3733804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170293#discussion_r857856974
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3014,7 +3014,7 @@ with pkgs;
>  
>    swaysome = callPackage ../tools/wayland/swaysome { };
>  
> -  swaytools = callPackage ../tools/wayland/swaytools { };
> +  swaytools = python3Packages.callPackage ../tools/wayland/swaytools { };

Adding this so I can use buildPythonApplication directly, without needing to use python3Packages.buildPythonApplication.
