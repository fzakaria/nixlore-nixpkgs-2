From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retro-gtk: init at 1.0.2
Date: Tue, 08 Jun 2021 20:03:40 +0000
Message-ID: <124168.rc647755786@nixpkgs.nixlore.dev>
In-Reply-To: <124168.patch.bf2a58483d07@nixpkgs.nixlore.dev>
References: <124168@nixpkgs.nixlore.dev> <124168.patch.bf2a58483d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124168#discussion_r647755786
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/retro-gtk/default.nix b/pkgs/development/libraries/retro-gtk/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    meson cmake pkg-config vala gtk-doc ninja
> +  ];
> +
> +  buildInputs = [
> +     epoxy glib gtk3 libpulseaudio libsamplerate gobject-introspection
> +  ];
> +
> +  patches = [

Again not a requirement but I prefer having the `patches` just after `src` since they are often updated together. See https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887.
