From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pidgin: 2.13.0 -> 2.14.6
Date: Wed, 14 Jul 2021 01:13:34 +0000
Message-ID: <129962.rc669210123@nixpkgs.nixlore.dev>
In-Reply-To: <129962.rc667538855@nixpkgs.nixlore.dev>
References: <129962@nixpkgs.nixlore.dev> <129962.rc667538855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129962#discussion_r669210123
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnt/default.nix b/pkgs/development/libraries/libgnt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sed "/^subdir('doc')$/d" -i meson.build
> +  '';
> +
> +  meta = with lib; {
> +    description = "An ncurses toolkit for creating text-mode graphical user interfaces";
> +    homepage = "https://keep.imfreedom.org/libgnt/libgnt/";
> +    license = licenses.gpl2Plus;
> +    platforms = platforms.unix;

Otherwise please add yourself because otherwise we cannot merge it.
