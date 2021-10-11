From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add qemuOvmfPackage option
Date: Mon, 11 Oct 2021 11:13:18 +0000
Message-ID: <141115.rc726021141@nixpkgs.nixlore.dev>
In-Reply-To: <141115.rc725503094@nixpkgs.nixlore.dev>
References: <141115@nixpkgs.nixlore.dev> <141115.rc725503094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141115#discussion_r726021141
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -109,6 +109,16 @@ in {
> [...]
> +      type = types.package;
> +      default = pkgs.OVMF;
> +      defaultText = literalExpression "pkgs.OVMF";
> +      example = literalExpression "pkgs.OVMF-secureBoot";
> +      description = ''
> +        OVMF package to use.
> +      '';
> +    };

Sounds good.
