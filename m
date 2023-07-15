From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make swraid optional
Date: Sat, 15 Jul 2023 02:10:14 +0000
Message-ID: <183314.rc1264287382@nixpkgs.nixlore.dev>
In-Reply-To: <183314.rc1264226934@nixpkgs.nixlore.dev>
References: <183314@nixpkgs.nixlore.dev> <183314.rc1264226934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183314#discussion_r1264287382
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/swraid.nix b/nixos/modules/tasks/swraid.nix
> @@ -1,47 +1,71 @@
> [...]
>  
> -  cfg = config.boot.initrd.services.swraid;
> +  cfg = config.boot.swraid;
>  
>  in {
>  
> -  options.boot.initrd.services.swraid = {
> +  options.boot.swraid = {

Opened #243577
