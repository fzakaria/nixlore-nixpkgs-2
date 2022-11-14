From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Mon, 14 Nov 2022 21:26:59 +0000
Message-ID: <201081.rc1022081823@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1020974319@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1020974319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1022081823
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +, xorg
> +, xwayland
> +, systemd
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "asusctl";
> +  version = "4.5.0";

done
