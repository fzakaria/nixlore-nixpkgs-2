From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Sat, 11 Dec 2021 15:20:00 +0000
Message-ID: <149487.rc767164382@nixpkgs.nixlore.dev>
In-Reply-To: <149487.patch.65e4745989cc@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev> <149487.patch.65e4745989cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#discussion_r767164382
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge-XT/default.nix b/pkgs/applications/audio/surge-XT/default.nix
> @@ -1,30 +1,70 @@
> [...]
> +    libXcursor
> +    alsa-lib
> +    libjack2
> +    lv2
> +  ];
> +
> +  cmakeFlags = [
> +    "-Bbuild"

See the comment on `buildPhase`.
```suggestion
    "surge-xt_LV2" "surge-fx_LV2" "surge-xt_Packaged" "surge-fx_Packaged"
```
