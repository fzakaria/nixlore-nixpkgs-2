From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: improved swtpm support
Date: Mon, 11 Oct 2021 15:06:52 +0000
Message-ID: <141242.rc726202347@nixpkgs.nixlore.dev>
In-Reply-To: <141242.patch.b2c759e4ad5e@nixpkgs.nixlore.dev>
References: <141242@nixpkgs.nixlore.dev> <141242.patch.b2c759e4ad5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141242#discussion_r726202347
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -109,6 +109,15 @@ in {
> [...]
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Allows libvirtd to use swtpm to create an emulated TPM.
> +      '';
> +    };
> +
> +

```suggestion
```
