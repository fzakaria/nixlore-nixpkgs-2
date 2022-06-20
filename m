From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nfs: clean-up and RFC42 compliance
Date: Mon, 20 Jun 2022 12:46:38 +0000
Message-ID: <177601.rc901624248@nixpkgs.nixlore.dev>
In-Reply-To: <177601.rc900464093@nixpkgs.nixlore.dev>
References: <177601@nixpkgs.nixlore.dev> <177601.rc900464093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177601#discussion_r901624248
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/nfsd.nix b/nixos/modules/services/network-filesystems/nfsd.nix
> @@ -1,175 +1,166 @@
> [...]
> -            Number of NFS server threads.  Defaults to the recommended value of 8.
> -          '';
> -        };
> +    settings = mkOption rec {
> +      type = format.type;
> +      default = { };
> +      description = ''
> +        Extra configuration options for /etc/nfs.conf.

Good point, will do.
