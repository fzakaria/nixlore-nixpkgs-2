From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system76-firmware: remove aarch64-linux support
Date: Wed, 24 Mar 2021 17:45:44 +0000
Message-ID: <116108.rc600719290@nixpkgs.nixlore.dev>
In-Reply-To: <116108.rc593508828@nixpkgs.nixlore.dev>
References: <116108@nixpkgs.nixlore.dev> <116108.rc593508828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116108#discussion_r600719290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/system76-firmware/default.nix b/pkgs/os-specific/linux/firmware/system76-firmware/default.nix
> @@ -29,11 +29,11 @@ rustPlatform.buildRustPackage rec {
> [...]
> -  meta = {
> +  meta = with lib; {
>      description = "Tools for managing firmware updates for system76 devices";
>      homepage = "https://github.com/pop-os/system76-firmware";
> -    license = lib.licenses.gpl3;
> -    maintainers = [ lib.maintainers.shlevy ];
> -    platforms = lib.platforms.linux;
> +    license = licenses.gpl3;

It does not mention later anywhere so it is gpl3Only.
