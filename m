From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/libvirtd: adds a tunable for ovmf build
Date: Sun, 25 Apr 2021 10:41:57 +0000
Message-ID: <113245.rc619793437@nixpkgs.nixlore.dev>
In-Reply-To: <113245.patch.162605324ed2@nixpkgs.nixlore.dev>
References: <113245@nixpkgs.nixlore.dev> <113245.patch.162605324ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113245#discussion_r619793437
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -98,6 +98,14 @@ in {
>        '';
>      };
>  
> +    ovmfPackage = mkOption {
> +      type = types.package;
> +      default = pkgs.OVMF;

```suggestion
      default = pkgs.OVMF;
      defaultText = "pkgs.OVMF";
```
