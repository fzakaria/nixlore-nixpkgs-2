From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam_mount: add support for FUSE-filesystems
Date: Tue, 08 Jun 2021 19:03:03 +0000
Message-ID: <126069.rc647718676@nixpkgs.nixlore.dev>
In-Reply-To: <126069.patch.57b04ed7edbe@nixpkgs.nixlore.dev>
References: <126069@nixpkgs.nixlore.dev> <126069.patch.57b04ed7edbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126069#discussion_r647718676
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam_mount.nix b/nixos/modules/security/pam_mount.nix
> @@ -29,6 +29,26 @@ in
> [...]
> +          Useful for example if you want to use some FUSE filesystems like bindfs.
> +        '';
> +      };
> +
> +      fuseMountOptions = mkOption {
> +        type = types.listOf types.str;
> +        default = [];
> +        example = [ "nodev" "nosuid" "force-user=%(USER)" "gid=%(USERGID)" "perms=0700" "chmod-deny" "chown-deny" "chgrp-deny" ];

Same here?
