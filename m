From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] yubikey-manager: 5.0.0 -> 5.0.1
Date: Wed, 08 Feb 2023 21:59:35 +0000
Message-ID: <215271.rc1100724331@nixpkgs.nixlore.dev>
In-Reply-To: <215271.rc1099814921@nixpkgs.nixlore.dev>
References: <215271@nixpkgs.nixlore.dev> <215271.rc1099814921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215271#discussion_r1100724331
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/yubioath-flutter/default.nix b/pkgs/applications/misc/yubioath-flutter/default.nix
> @@ -10,19 +10,19 @@
>  }:
>  let
>    vendorHashes = {
> -    x86_64-linux = "sha256-BwhWA8N0S55XkljDKPNkDhsj0QSpmJJ5MwEnrPjymS8=";
> -    aarch64-linux = "sha256-T1aGz3+2Sls+rkUVDUo39Ky2igg+dxGSUaf3qpV7ovQ=";
> +    x86_64-linux = "sha256-Upe0cEDG02RJD50Ht9VNMwkelsJHX8zOuJZssAhMuMY=";
> +    aarch64-linux = "sha256-Upe0cEDG02RJD50Ht9VNMwkelsJHX8zOuJZssAhMuMY=";

Thanks! I thought using `pkgsCross` would work but apparently not. Is there a way to get the SHA for an arch I don't have a device for without ofborg?
