From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayfire: 0.7.2 -> 0.7.3
Date: Fri, 24 Jun 2022 19:43:12 +0000
Message-ID: <178093.rc906360842@nixpkgs.nixlore.dev>
In-Reply-To: <178093.rc900693965@nixpkgs.nixlore.dev>
References: <178093@nixpkgs.nixlore.dev> <178093.rc900693965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178093#discussion_r906360842
X-GitHub-Login: wucke13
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

@Pacman99 I don't see an obvious reason why it should be in `propagatedBuildInputs`, why would you propose that?
