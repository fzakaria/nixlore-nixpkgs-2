From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: add `package` option
Date: Mon, 14 Aug 2023 16:49:56 +0000
Message-ID: <248390.rc1293726955@nixpkgs.nixlore.dev>
In-Reply-To: <248390.rc1293106706@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev> <248390.rc1293106706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390#discussion_r1293726955
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -61,6 +61,8 @@ in {
>        '';
>      };
>  
> +    package = mkPackageOption pkgs "picom" { };

Still, it's better to use the MD version which makes it easy to backport changes to 23.05 if needed.
