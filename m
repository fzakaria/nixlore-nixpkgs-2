From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init
Date: Mon, 04 Apr 2022 02:42:42 +0000
Message-ID: <167060.rc841330325@nixpkgs.nixlore.dev>
In-Reply-To: <167060.patch.7d24be4b1434@nixpkgs.nixlore.dev>
References: <167060@nixpkgs.nixlore.dev> <167060.patch.7d24be4b1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167060#discussion_r841330325
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/godns.nix b/nixos/modules/services/misc/godns.nix
> @@ -0,0 +1,182 @@
> [...]
> +
> +      resolver = mkOption {
> +        type = types.str;
> +        default = "8.8.8.8";
> +        description = "Address of a public DNS server to use.";
> +      };
> +
> +      extraConf = mkOption {

Most of the existing modules in nixpkgs tend to use the name `extraConfig`, I think it might be better to use `extraConfig` instead of `extraConf`.
