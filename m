From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: support `aarch64-linux`
Date: Mon, 19 Jun 2023 03:57:13 +0000
Message-ID: <238506.rc1233494495@nixpkgs.nixlore.dev>
In-Reply-To: <238506.patch.4da27723f313@nixpkgs.nixlore.dev>
References: <238506@nixpkgs.nixlore.dev> <238506.patch.4da27723f313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238506#discussion_r1233494495
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad-vpn/default.nix b/pkgs/applications/networking/mullvad-vpn/default.nix
> @@ -64,16 +64,26 @@ let
> [...]
> +    "x86_64-linux" = fetchurl {
> +      url = "https://github.com/mullvad/mullvadvpn-app/releases/download/${version}/MullvadVPN-${version}_amd64.deb";
> +      sha256 = "sha256-+XK9xUeSs93egmtsQ7qATug/n9taeQkmc4ZgObPYvn4=";
> +    };
> +
> +    "aarch64-linux" = fetchurl {
> +      url = "https://github.com/mullvad/mullvadvpn-app/releases/download/${version}/MullvadVPN-${version}_arm64.deb";
> +      sha256 = "sha256-19pr53exKUO3ACVvDA6afTKAG86mhI84hs/N/X2L3gk=";

```suggestion
      hash = "sha256-19pr53exKUO3ACVvDA6afTKAG86mhI84hs/N/X2L3gk=";
```
