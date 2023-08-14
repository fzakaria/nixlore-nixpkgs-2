From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: add `package` option
Date: Mon, 14 Aug 2023 16:46:57 +0000
Message-ID: <248390.rc1293724042@nixpkgs.nixlore.dev>
In-Reply-To: <248390.rc1293106706@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev> <248390.rc1293106706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390#discussion_r1293724042
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -61,6 +61,8 @@ in {
>        '';
>      };
>  
> +    package = mkPackageOption pkgs "picom" { };

As of d36f950d40536, `mkPackageOptionMD` is an alias for `mkPackageOption` :)
