From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Use explicit setup subcommand
Date: Wed, 28 Sep 2022 06:06:37 +0000
Message-ID: <193152.rc981979588@nixpkgs.nixlore.dev>
In-Reply-To: <193152.rc981846122@nixpkgs.nixlore.dev>
References: <193152@nixpkgs.nixlore.dev> <193152.rc981846122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193152#discussion_r981979588
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/setup-hook.sh b/pkgs/development/tools/build-managers/meson/setup-hook.sh
> @@ -20,7 +20,7 @@ mesonConfigurePhase() {
>  
>      echo "meson flags: $mesonFlags ${mesonFlagsArray[@]}"
>  
> -    meson build $mesonFlags "${mesonFlagsArray[@]}"
> +    meson setup build $mesonFlags "${mesonFlagsArray[@]}"

I'm also a personal fan of `meson setup builddir/`, truth be told.
