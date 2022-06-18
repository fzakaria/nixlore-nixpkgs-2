From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: 0.7.2 -> 0.7.3
Date: Sat, 18 Jun 2022 04:06:12 +0000
Message-ID: <178093.rc900693965@nixpkgs.nixlore.dev>
In-Reply-To: <178093.patch.ac5778119d0d@nixpkgs.nixlore.dev>
References: <178093@nixpkgs.nixlore.dev> <178093.patch.ac5778119d0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178093#discussion_r900693965
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wf-shell.nix b/pkgs/applications/window-managers/wayfire/wf-shell.nix
> @@ -15,7 +16,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ meson ninja pkg-config wayland ];
>    buildInputs = [
> -    alsa-lib gtkmm3 gtk-layer-shell pulseaudio wayfire wf-config
> +    alsa-lib gtkmm3 gtk-layer-shell pulseaudio wayfire wf-config wlroots

should `wlroots` be in propagatedBuildInputs for `wayfire`?
