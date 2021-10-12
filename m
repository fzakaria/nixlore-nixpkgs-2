From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flashrom: Add support for Segger J-Link devices
Date: Tue, 12 Oct 2021 19:53:24 +0000
Message-ID: <140902.rc727446822@nixpkgs.nixlore.dev>
In-Reply-To: <140902.patch.20785d5f4dad@nixpkgs.nixlore.dev>
References: <140902@nixpkgs.nixlore.dev> <140902.patch.20785d5f4dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140902#discussion_r727446822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/flashrom/default.nix b/pkgs/tools/misc/flashrom/default.nix
> @@ -19,23 +20,23 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
> -  mesonFlags = lib.optionals stdenv.isAarch64 [ "-Dpciutils=false" ];
> -  nativeBuildInputs = [ meson pkg-config ninja installShellFiles ];
> -  buildInputs = [ libftdi1 libusb1 pciutils ];
> -
>    meta = with lib; {
>      homepage = "http://www.flashrom.org";

```suggestion
    homepage = "https://www.flashrom.org/";
```
