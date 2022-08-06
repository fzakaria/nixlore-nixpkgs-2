From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sat, 06 Aug 2022 17:36:22 +0000
Message-ID: <183717.rc939554568@nixpkgs.nixlore.dev>
In-Reply-To: <183717.rc939530708@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.rc939530708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r939554568
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -461,6 +473,7 @@ let
>              account [success=ok default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_admin.so
>            '' +
>            ''
> +            account required pam_unix.so

The long description for this is [here](https://github.com/NixOS/nixpkgs/pull/183717#issuecomment-1200510251). But I will add a comment to this.
