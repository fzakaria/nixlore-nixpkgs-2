From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wineUnstable: 6.9 -> 6.10
Date: Sat, 12 Jun 2021 12:05:08 +0000
Message-ID: <126612.rc650385328@nixpkgs.nixlore.dev>
In-Reply-To: <126612.rc650384033@nixpkgs.nixlore.dev>
References: <126612@nixpkgs.nixlore.dev> <126612.rc650384033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126612#discussion_r650385328
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/wine/sources.nix b/pkgs/misc/emulators/wine/sources.nix
> @@ -65,17 +65,12 @@ in rec {
> [...]
> -    # Fix https://bugs.winehq.org/show_bug.cgi?id=51172
> -    rev = "5bbe3e47a559b3c04bc8791e0b398a271c772af7";
> +    rev = "v${version}";
>  
> -    # Actually only "d3d11-Deferred_Context" cause problems, two others only dependencies
> -    # see FIXME above
> -    disabledPatchsets = [ "d3d11-Deferred_Context" "wined3d-CSMT_Main" "nvapi-Stub_DLL" "nvcuvid-CUDA_Video_Support" "nvencodeapi-Video_Encoder" ];
> +     disabledPatchsets = [ ];

Done
