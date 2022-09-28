From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: Use explicit setup subcommand
Date: Wed, 28 Sep 2022 01:21:12 +0000
Message-ID: <193152.rc981854981@nixpkgs.nixlore.dev>
In-Reply-To: <193152.rc981846122@nixpkgs.nixlore.dev>
References: <193152@nixpkgs.nixlore.dev> <193152.rc981846122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193152#discussion_r981854981
X-GitHub-Login: jtojnar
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

It is the name of the directory where the generated files will be placed. Added a link to the [introducing commit](https://github.com/mesonbuild/meson/commit/3c7ab542c0c4770241eae149b0d4cd8de329aee0) for more context.
