From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: 6.6.0 -> 6.8.0
Date: Thu, 14 Jan 2021 11:10:48 +0000
Message-ID: <109332.rc557318133@nixpkgs.nixlore.dev>
In-Reply-To: <109332.rc557088194@nixpkgs.nixlore.dev>
References: <109332@nixpkgs.nixlore.dev> <109332.rc557088194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109332#discussion_r557318133
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -17,37 +18,40 @@ let
> [...]
> +    ./0001-meson-add-sysconfdir_install.patch
> +  ];
> +
>    nativeBuildInputs = [
> -    makeWrapper pkgconfig docutils
> -  ] ++ optionals (!buildFromTarball) [
> -    autoreconfHook
> +    ninja meson cmake makeWrapper pkgconfig docutils

Updated, thanks!
