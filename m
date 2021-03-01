From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] brltty: 6.1 -> 6.3; nixos/brltty: use upstream units
Date: Mon, 01 Mar 2021 14:09:53 +0000
Message-ID: <114745.rc584739542@nixpkgs.nixlore.dev>
In-Reply-To: <114745.patch.13375265e4be@nixpkgs.nixlore.dev>
References: <114745@nixpkgs.nixlore.dev> <114745.patch.13375265e4be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114745#discussion_r584739542
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/brltty/default.nix b/pkgs/tools/misc/brltty/default.nix
> @@ -26,17 +28,59 @@ stdenv.mkDerivation rec {
>        It drives the braille display, and provides complete screen review functionality.
>        Some speech capability has also been incorporated.
>      '';
> -    homepage = "http://www.brltty.com/";
> -    license = lib.licenses.gpl2;
> +    homepage = "https://brltty.app";
> +    license = lib.licenses.gpl2Plus;
>      maintainers = [ lib.maintainers.bramd ];

We could shorten this by using ``meta = with lib; {``
