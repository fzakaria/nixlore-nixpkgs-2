From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/uvesafb: init
Date: Sat, 22 Oct 2022 22:20:37 +0000
Message-ID: <197229.rc1002591017@nixpkgs.nixlore.dev>
In-Reply-To: <197229.rc1002586344@nixpkgs.nixlore.dev>
References: <197229@nixpkgs.nixlore.dev> <197229.rc1002586344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197229#discussion_r1002591017
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/uvesafb.nix b/nixos/modules/system/boot/uvesafb.nix
> @@ -0,0 +1,45 @@
> [...]
> +        type = lib.types.package;
> +
> +        description = lib.mdDoc "Which v86d package to use with uvesafb";
> +
> +        defaultText = "config.boot.kernelPackages.v86d.overrideAttrs (old: {
> +          hardeningDisable = [ \"all\" ];
> +        })";
> +

It crashes without this.
