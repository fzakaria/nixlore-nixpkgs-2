From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-desktop: support ozone
Date: Sat, 22 Apr 2023 19:36:47 +0000
Message-ID: <227673.rc1174454550@nixpkgs.nixlore.dev>
In-Reply-To: <227673.rc1174453425@nixpkgs.nixlore.dev>
References: <227673@nixpkgs.nixlore.dev> <227673.rc1174453425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227673#discussion_r1174454550
X-GitHub-Login: m-bdf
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

Oh alright I'll remove this change then, sorry.
