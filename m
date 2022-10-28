From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zfs: introduce option to control hibernation
Date: Fri, 28 Oct 2022 10:11:40 +0000
Message-ID: <171680.rc1007898164@nixpkgs.nixlore.dev>
In-Reply-To: <171680.patch.a53858010b57@nixpkgs.nixlore.dev>
References: <171680@nixpkgs.nixlore.dev> <171680.patch.a53858010b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171680#discussion_r1007898164
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -226,6 +226,15 @@ in
> [...]
>  
> +      allowHibernation = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = lib.mdDoc ''
> +          Allow hibernation support, this may be a unsafe option depending on your
> +          setup. Make sure to NOT use Swap on ZFS.
> +          '';

```suggestion
        '';
```
