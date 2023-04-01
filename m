From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wayfire: 0.7.2 -> 0.7.5
Date: Sat, 01 Apr 2023 18:47:56 +0000
Message-ID: <220714.rc1155155322@nixpkgs.nixlore.dev>
In-Reply-To: <220714.rc1154947172@nixpkgs.nixlore.dev>
References: <220714@nixpkgs.nixlore.dev> <220714.rc1154947172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220714#discussion_r1155155322
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/default.nix b/pkgs/applications/window-managers/wayfire/default.nix
> @@ -1,33 +1,89 @@
> [...]
> -  buildInputs = [
> -    cairo doctest libdrm libexecinfo libinput libjpeg libxkbcommon wayland
> -    wayland-protocols wf-config wlroots mesa
> +  nativeBuildInputs = [
> +    cmake
> +    meson
> +    ninja
> +    pkg-config

meson use cmake to find `doctest`,   I tend to put them in `nativeCheckInputs`
