From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fwupd: enable udisks2
Date: Wed, 04 Jan 2023 07:03:04 +0000
Message-ID: <208864.rc1061183017@nixpkgs.nixlore.dev>
In-Reply-To: <208864.rc1061002811@nixpkgs.nixlore.dev>
References: <208864@nixpkgs.nixlore.dev> <208864.rc1061002811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208864#discussion_r1061183017
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -158,6 +158,8 @@ in {
>  
>      services.udev.packages = [ cfg.package ];
>  
> +    services.udisks2.enable = true;

Yes ! I corrected it :)
