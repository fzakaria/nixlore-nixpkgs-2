From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bottles: fix GStreamer on 32 bit apps
Date: Sat, 26 Aug 2023 21:23:24 +0000
Message-ID: <248898.rc1306567122@nixpkgs.nixlore.dev>
In-Reply-To: <248898.rc1292749377@nixpkgs.nixlore.dev>
References: <248898@nixpkgs.nixlore.dev> <248898.rc1292749377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248898#discussion_r1306567122
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bottles/fhsenv.nix b/pkgs/applications/misc/bottles/fhsenv.nix
> @@ -92,10 +91,6 @@ let fhsEnv = {
>        zlib # Freetype
>      ] ++ xorgDeps pkgs
>      ++ extraLibraries pkgs;
> -
> -  profile = ''
> -    export GST_PLUGIN_PATH=/usr/lib32/gstreamer-1.0:/usr/lib64/gstreamer-1.0
> -  '';

Test done. It is not needed.
