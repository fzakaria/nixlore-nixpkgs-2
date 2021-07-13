From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: 1.16.6 -> 1.16.8
Date: Tue, 13 Jul 2021 21:18:44 +0000
Message-ID: <130122.rc669117885@nixpkgs.nixlore.dev>
In-Reply-To: <130122.patch.b8edd5a22448@nixpkgs.nixlore.dev>
References: <130122@nixpkgs.nixlore.dev> <130122.patch.b8edd5a22448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130122#discussion_r669117885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/modem-manager/default.nix b/pkgs/tools/networking/modem-manager/default.nix
> @@ -5,22 +5,13 @@
> [...]
> -    sha256 = "05wn94x71qr36avxjzvyf56nj5illynnf9nn15b17lv61wkbd41a";
> +    sha256 = "sha256-If36+UFxJhrZ2ZdxiU9a3kvDnvPR/x1CEFTRRxPpeIA=";
>    };
>  
> -  patches = [
> -    # Fix a broken test.
> -    # https://gitlab.freedesktop.org/mobile-broadband/ModemManager/-/merge_requests/556
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
