From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: add qemuOvmfPackage option
Date: Sat, 16 Oct 2021 19:23:09 +0000
Message-ID: <141115.rc730302828@nixpkgs.nixlore.dev>
In-Reply-To: <141115.patch.55803f77a372@nixpkgs.nixlore.dev>
References: <141115@nixpkgs.nixlore.dev> <141115.patch.55803f77a372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141115#discussion_r730302828
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -109,6 +109,16 @@ in {
>        '';
>      };
>  
> +    qemuOvmfPackage = mkOption {
> +      type = types.package;
> +      default = pkgs.OVMF;
> +      defaultText = literalExpression "pkgs.OVMF";
> +      example = literalExpression "pkgs.OVMF-secureBoot";

```suggestion
      example = literalExpression "pkgs.OVMFFull";
```
