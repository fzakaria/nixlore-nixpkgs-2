From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Use explicit setup subcommand
Date: Wed, 28 Sep 2022 00:59:05 +0000
Message-ID: <193152.rc981846122@nixpkgs.nixlore.dev>
In-Reply-To: <193152.patch.d83a3d03a34b@nixpkgs.nixlore.dev>
References: <193152@nixpkgs.nixlore.dev> <193152.patch.d83a3d03a34b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193152#discussion_r981846122
X-GitHub-Login: AndersonTorres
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

Just for the occasion: `build` is the name of directory or is a sub-subcommand?

As far as I remember, there was an old bug about this...
