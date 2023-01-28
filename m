From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dxvk: 2.0 -> 2.1
Date: Sat, 28 Jan 2023 07:40:10 +0000
Message-ID: <213026.rc1089674265@nixpkgs.nixlore.dev>
In-Reply-To: <213026.rc1089673623@nixpkgs.nixlore.dev>
References: <213026@nixpkgs.nixlore.dev> <213026.rc1089673623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213026#discussion_r1089674265
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -37203,6 +37203,8 @@ with pkgs;
>    dump = callPackage ../tools/backup/dump { };
>  
>    dxvk = callPackage ../misc/dxvk { };
> +  dxvk_1 = callPackage ../misc/dxvk/dxvk.nix { dxvkVersion = "1.10"; };
> +  dxvk_2 = callPackage ../misc/dxvk/dxvk.nix { dxvkVersion = "2.1"; };

Ah, I see. The script is added only in dxvk, and version is chosen automatically there. Maybe describe it somewhere, like in dxvk description?
