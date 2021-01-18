From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: 5.4.53350.1027 -> 5.4.57862.0110
Date: Mon, 18 Jan 2021 09:14:34 +0000
Message-ID: <109602.rc559415195@nixpkgs.nixlore.dev>
In-Reply-To: <109602.rc559217434@nixpkgs.nixlore.dev>
References: <109602@nixpkgs.nixlore.dev> <109602.rc559217434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109602#discussion_r559415195
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/zoom-us/default.nix b/pkgs/applications/networking/instant-messengers/zoom-us/default.nix
> @@ -1,128 +1,119 @@
> [...]
> +    xorg.xcbutilimage
> +    xorg.xcbutilkeysyms
> +    xorg.libXfixes
> +    xorg.libXtst
> +  ] ++ lib.optional (pulseaudioSupport) libpulseaudio);
> +
> +in stdenv.mkDerivation {
> +  name = "zoom-${version}";

This was a mistake. At some point I switched to fhsUserEnv where I had to strip the version number.
