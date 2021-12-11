From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Surge-XT: unstable-2021-11-07 -> unstable-2021-12-11
Date: Sat, 11 Dec 2021 15:12:24 +0000
Message-ID: <149487.rc767163710@nixpkgs.nixlore.dev>
In-Reply-To: <149487.patch.65e4745989cc@nixpkgs.nixlore.dev>
References: <149487@nixpkgs.nixlore.dev> <149487.patch.65e4745989cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149487#discussion_r767163710
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/surge-XT/default.nix b/pkgs/applications/audio/surge-XT/default.nix
> @@ -1,30 +1,70 @@
> [...]
> +
> +  cmakeFlags = [
> +    "-Bbuild"
> +    "-DJUCE_SUPPORTS_LV2=True"
> +    "-DSURGE_JUCE_PATH=${juce-lv2}"
> +  ];
> +
> +  enableParallelBuilding = true;

This is enabled by default with CMake.
```suggestion
```
