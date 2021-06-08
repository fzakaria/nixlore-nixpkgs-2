From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam_mount: add support for FUSE-filesystems
Date: Tue, 08 Jun 2021 19:53:47 +0000
Message-ID: <126069.rc647749759@nixpkgs.nixlore.dev>
In-Reply-To: <126069.rc647718583@nixpkgs.nixlore.dev>
References: <126069@nixpkgs.nixlore.dev> <126069.rc647718583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126069#discussion_r647749759
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam_mount.nix b/nixos/modules/security/pam_mount.nix
> @@ -29,6 +29,26 @@ in
>            xlink:href="http://pam-mount.sourceforge.net/pam_mount.conf.5.html" />.
>          '';
>        };
> +
> +      additionalSearchPaths = mkOption {
> +        type = types.listOf types.package;
> +        default = [];
> +        example = "[ pkgs.bindfs ]";

Fixed it
