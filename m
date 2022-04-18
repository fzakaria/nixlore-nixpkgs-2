From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Systemd stage 1 networkd
Date: Mon, 18 Apr 2022 08:15:26 +0000
Message-ID: <169116.rc851965015@nixpkgs.nixlore.dev>
In-Reply-To: <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
References: <169116@nixpkgs.nixlore.dev> <169116.patch.dd392d7c7694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169116#discussion_r851965015
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -69,18 +69,10 @@ let
>      "systemd-reboot.service"
>      "systemd-sysctl.service"
>      "systemd-tmpfiles-setup-dev.service"
> -    "systemd-tmpfiles-setup.service"
> +    # This imposes an ordering the prevents remote access during disk unlock

```suggestion
    # This imposes an ordering that prevents remote access during disk unlock
```
