From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: Add support for Segger J-Link devices
Date: Sun, 17 Oct 2021 15:16:19 +0000
Message-ID: <140902.rc730431395@nixpkgs.nixlore.dev>
In-Reply-To: <140902.rc730430806@nixpkgs.nixlore.dev>
References: <140902@nixpkgs.nixlore.dev> <140902.rc730430806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140902#discussion_r730431395
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -19,29 +19,30 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  mesonFlags = lib.optionals stdenv.isAarch64 [ "-Dpciutils=false" ];
> -  nativeBuildInputs = [ meson pkg-config ninja installShellFiles ];
> -  buildInputs = [ libftdi1 libusb1 pciutils ];
> -
>    meta = with lib; {
> -    homepage = "http://www.flashrom.org";
> +    homepage = "https://www.flashrom.org";

Such "small" or somewhat unimportant changes can be done in the same patch. Just changed it some days ago on behalf of @SuperSandro2000.
