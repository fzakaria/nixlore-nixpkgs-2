From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: enable udisks2
Date: Tue, 03 Jan 2023 22:23:41 +0000
Message-ID: <208864.rc1061002811@nixpkgs.nixlore.dev>
In-Reply-To: <208864.patch.b069f6230dde@nixpkgs.nixlore.dev>
References: <208864@nixpkgs.nixlore.dev> <208864.patch.b069f6230dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208864#discussion_r1061002811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -158,6 +158,8 @@ in {
>  
>      services.udev.packages = [ cfg.package ];
>  
> +    services.udisks2.enable = true;

```suggestion
    # required to update the firmware of disks
    services.udisks2.enable = true;
```
is that correct?
