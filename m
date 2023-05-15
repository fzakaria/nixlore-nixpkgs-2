From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xp-pen-deco-01-v2-driver: 3.3.9 -> 3.2.4
Date: Mon, 15 May 2023 13:25:35 +0000
Message-ID: <230892.rc1193834713@nixpkgs.nixlore.dev>
In-Reply-To: <230892.patch.6ad253649458@nixpkgs.nixlore.dev>
References: <230892@nixpkgs.nixlore.dev> <230892.patch.6ad253649458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230892#discussion_r1193834713
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
> @@ -20,17 +21,18 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "xp-pen-deco-01-v2-driver";
> -  version = "3.3.9.230222-1";
> +  version = "3.2.3.230215-1";

-1 is probably an artifact of the debian file generator and not actually part of the version.
