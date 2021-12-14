From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vice: 3.1 -> 3.5
Date: Tue, 14 Dec 2021 07:43:59 +0000
Message-ID: <148794.rc768388856@nixpkgs.nixlore.dev>
In-Reply-To: <148794.patch.b83b5dc1ecc6@nixpkgs.nixlore.dev>
References: <148794@nixpkgs.nixlore.dev> <148794.patch.b83b5dc1ecc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148794#discussion_r768388856
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/vice/default.nix b/pkgs/misc/emulators/vice/default.nix
> @@ -1,20 +1,60 @@
> [...]
> +    libpng
> +    giflib
> +    libjpeg
> +    alsa-lib
> +    readline
> +    libGLU
> +    libGL
> +    pkg-config

Maybe some of these belongs to nativeBuildInputs? would you like to check that?
