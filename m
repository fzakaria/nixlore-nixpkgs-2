From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: 2020-07-14 -> 2021-03-15
Date: Tue, 06 Apr 2021 00:43:44 +0000
Message-ID: <116608.rc607414014@nixpkgs.nixlore.dev>
In-Reply-To: <116608.patch.0dd97c4c3eb0@nixpkgs.nixlore.dev>
References: <116608@nixpkgs.nixlore.dev> <116608.patch.0dd97c4c3eb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116608#discussion_r607414014
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
> @@ -71,6 +89,7 @@ stdenv.mkDerivation rec {
>          tal-vocoder-2
>          temper
>          vex
> +        vitalium
>          wolpertinger
>      '';
>      license = with licenses; [ gpl2 gpl3 gpl2Plus lgpl3 mit ];

Can you please update them to use Only and Plus variants.
