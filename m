From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Mesa spring cleaning
Date: Sat, 28 Jan 2023 13:35:01 +0000
Message-ID: <213158.rc1089734453@nixpkgs.nixlore.dev>
In-Reply-To: <213158.rc1089733139@nixpkgs.nixlore.dev>
References: <213158@nixpkgs.nixlore.dev> <213158.rc1089733139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213158#discussion_r1089734453
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -149,6 +150,7 @@ self = stdenv.mkDerivation {
>      libX11 libXext libxcb libXt libXfixes libxshmfence libXrandr
>      libffi libvdpau libelf libXvMC
>      libpthreadstubs openssl /*or another sha1 provider*/
> +    zstd

It's used for shader caches if available, which should be a tiny bit faster than zlib.
