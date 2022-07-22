From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Fri, 22 Jul 2022 09:32:15 +0000
Message-ID: <169116.rc927474347@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r927474347
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -135,6 +127,13 @@ let
>    };
>  
>  in {
> +  options.boot.initrd.environment.etc = mkOption {
> +    description = "Set of files that have to be linked in /etc";
> +    visible = false;
> +    default = {};
> +    type = options.environment.etc.type;

```suggestion
    type = options.environment.etc.type;
    visible = false;
    default = {};
    description = "Set of files that have to be linked in /etc";
```
