From: "PanAeon" <PanAeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add puae retroarch core
Date: Mon, 03 Oct 2022 19:46:01 +0000
Message-ID: <194247.rc986159634@nixpkgs.nixlore.dev>
In-Reply-To: <194247.rc986118578@nixpkgs.nixlore.dev>
References: <194247@nixpkgs.nixlore.dev> <194247.rc986118578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194247#discussion_r986159634
X-GitHub-Login: PanAeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/cores.nix b/pkgs/applications/emulators/retroarch/cores.nix
> @@ -732,7 +732,8 @@ in
>      description = "Amiga emulator based on WinUAE";
>      license = lib.licenses.gpl2Only;
>      makefile = "Makefile";
> -      postPatch = ''
> +    # Delete this patch after https://github.com/libretro/libretro-uae/pull/529 is merged
> +    postPatch = ''

Didn't find `pull request url + .patch` the first time, and didn't want to include the patch in the source tree. Thank you for suggestion
