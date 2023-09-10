From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-23.05] Linux kernel updates 2023-09-06
Date: Sun, 10 Sep 2023 16:08:34 +0000
Message-ID: <254360.rc1320794789@nixpkgs.nixlore.dev>
In-Reply-To: <254360.patch.89b41b3408ea@nixpkgs.nixlore.dev>
References: <254360@nixpkgs.nixlore.dev> <254360.patch.89b41b3408ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254360#discussion_r1320794789
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-6.5.nix b/pkgs/os-specific/linux/kernel/linux-6.5.nix
> @@ -3,7 +3,7 @@
>  with lib;
>  
>  buildLinux (args // rec {
> -  version = "6.5.1";
> +  version = "6.5.2";

Version bumped, but not hash; Please, do not merge until this is fixed.
