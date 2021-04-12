From: "tomcur" <tomcur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] distrho-ports: 2020-07-14 -> 2021-03-15
Date: Mon, 12 Apr 2021 13:36:59 +0000
Message-ID: <116608.rc611635380@nixpkgs.nixlore.dev>
In-Reply-To: <116608.rc607414014@nixpkgs.nixlore.dev>
References: <116608@nixpkgs.nixlore.dev> <116608.rc607414014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116608#discussion_r611635380
X-GitHub-Login: tomcur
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

Done. The various plugins are licensed differently (and some unclearly), so it's quite a list.
