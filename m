From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waybar: 0.9.8 -> 0.9.9
Date: Sun, 16 Jan 2022 18:28:43 +0000
Message-ID: <155243.rc785478781@nixpkgs.nixlore.dev>
In-Reply-To: <155243.patch.eda3747c9fc4@nixpkgs.nixlore.dev>
References: <155243@nixpkgs.nixlore.dev> <155243.patch.eda3747c9fc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155243#discussion_r785478781
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
>    strictDeps = false;
>  
>    buildInputs = with lib;
> -    [ wayland wlroots gtkmm3 libsigcxx jsoncpp spdlog gtk-layer-shell howard-hinnant-date libxkbcommon ]
> +    [ wayland wlroots gtkmm3 libsigcxx jsoncpp spdlog gtk-layer-shell howard-hinnant-date libxkbcommon catch2 ]

Double check but I think this should be a checkInput; it's only used for tests
