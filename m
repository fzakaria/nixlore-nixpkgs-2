From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-desktop: support ozone
Date: Sat, 22 Apr 2023 19:35:30 +0000
Message-ID: <227673.rc1174454455@nixpkgs.nixlore.dev>
In-Reply-To: <227673.rc1174453425@nixpkgs.nixlore.dev>
References: <227673@nixpkgs.nixlore.dev> <227673.rc1174453425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227673#discussion_r1174454455
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/github-desktop/default.nix b/pkgs/applications/version-management/github-desktop/default.nix
> @@ -45,7 +46,7 @@ stdenv.mkDerivation rec {
>      alsa-lib
>      cups
>      mesa
> -    openssl
> +    openssl_1_1

`openssl` is actually `openssl_1_1` in this package, see https://github.com/NixOS/nixpkgs/blob/423204a9821710b7f85af25aefea83aaef1ed0f3/pkgs/top-level/all-packages.nix#L3341-L3344.
