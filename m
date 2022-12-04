From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add more replacements
Date: Sun, 04 Dec 2022 21:59:40 +0000
Message-ID: <204287.rc1039036750@nixpkgs.nixlore.dev>
In-Reply-To: <204287.patch.9a34bb217efa@nixpkgs.nixlore.dev>
References: <204287@nixpkgs.nixlore.dev> <204287.patch.9a34bb217efa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204287#discussion_r1039036750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/no-x-libs.nix b/nixos/modules/config/no-x-libs.nix
> @@ -42,6 +42,14 @@ with lib;
>        networkmanager-sstp = super.networkmanager-vpnc.override { withGnome = false; };
>        networkmanager-vpnc = super.networkmanager-vpnc.override { withGnome = false; };
>        qemu = super.qemu.override { gtkSupport = false; spiceSupport = false; sdlSupport = false; };
> +      stoken = super.stoken.override { withGTK3 = false; };

Also I just noticed the list was sorted alphabetical before and I think we want to keep that
