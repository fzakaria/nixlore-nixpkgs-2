From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/klipper: Add Klipper firmware options
Date: Mon, 21 Mar 2022 23:07:50 +0000
Message-ID: <165151.rc831613072@nixpkgs.nixlore.dev>
In-Reply-To: <165151.rc831585262@nixpkgs.nixlore.dev>
References: <165151@nixpkgs.nixlore.dev> <165151.rc831585262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165151#discussion_r831613072
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/klipper.nix b/nixos/modules/services/misc/klipper.nix
> @@ -69,6 +67,26 @@ in
> [...]
> +
> +                WARNING: Be careful with this option. Enabling this will automatically flash your microcontroller on e.g. nixos-rebuild.
> +                This can potentially brick your microcontroller. Alternatively, use `klipper-flash-$mcu` to flash manually.
> +              '';
> +              firmwareConfig = mkOption {
> +                type = path;
> +                description = "Path to firmware config which is generated using `klipper-genconf`";
> +              };

Done in cc3dcdbf0c3b3c263acf839e9171d7270e4f92ce, as it requires changes at other places as well.
