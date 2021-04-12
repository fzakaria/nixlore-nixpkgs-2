From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distrho: 2020-07-14 -> 2021-03-15
Date: Mon, 12 Apr 2021 01:18:50 +0000
Message-ID: <118928.rc611277443@nixpkgs.nixlore.dev>
In-Reply-To: <118928.patch.41eb9d6a8554@nixpkgs.nixlore.dev>
References: <118928@nixpkgs.nixlore.dev> <118928.patch.41eb9d6a8554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118928#discussion_r611277443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/distrho/default.nix b/pkgs/applications/audio/distrho/default.nix
> @@ -71,9 +89,10 @@ stdenv.mkDerivation rec {
>          tal-vocoder-2
>          temper
>          vex
> +        vitalium
>          wolpertinger
>      '';
> -    license = with licenses; [ gpl2 gpl3 gpl2Plus lgpl3 mit ];
> +    license = with licenses; [ gpl2Only gpl3Onlu gpl2Plus lgpl2Plus lgpl3Only mit ];

```suggestion
    license = with licenses; [ gpl2Only gpl3Only gpl2Plus lgpl2Plus lgpl3Only mit ];
```
