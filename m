From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modprobe: add boot.initrd.extraModprobeConfig option
Date: Thu, 11 Nov 2021 18:44:45 +0000
Message-ID: <145013.rc747736895@nixpkgs.nixlore.dev>
In-Reply-To: <145013.patch.1c58cdbeed88@nixpkgs.nixlore.dev>
References: <145013@nixpkgs.nixlore.dev> <145013.patch.1c58cdbeed88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145013#discussion_r747736895
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/modprobe.nix b/nixos/modules/system/boot/modprobe.nix
> @@ -34,6 +34,23 @@ with lib;
> [...]
> +      default = "";
> +      example =
> +        ''
> +          options zfs zfs_arc_max=1073741824
> +        '';
> +      description = ''
> +        Does exactly the same thing as
> +        <option>boot.initrd.extraModprobeConfig</option>, except

I may be wrong, but:
```suggestion
        <option>boot.extraModprobeConfig</option>, except
```
