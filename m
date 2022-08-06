From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos: add mysql/mariadb user authentication module
Date: Sat, 06 Aug 2022 13:48:29 +0000
Message-ID: <183717.rc939530708@nixpkgs.nixlore.dev>
In-Reply-To: <183717.patch.1a35b5aacb88@nixpkgs.nixlore.dev>
References: <183717@nixpkgs.nixlore.dev> <183717.patch.1a35b5aacb88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183717#discussion_r939530708
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -461,6 +473,7 @@ let
>              account [success=ok default=ignore] ${pkgs.google-guest-oslogin}/lib/security/pam_oslogin_admin.so
>            '' +
>            ''
> +            account required pam_unix.so

What was the reason behind that btw? Haven't checked, but if it has to do something with ordering in the config file it should be documented in a comment here.
