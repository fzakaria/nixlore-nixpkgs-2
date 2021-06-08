From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retro-gtk: init at 1.0.2
Date: Tue, 08 Jun 2021 20:02:34 +0000
Message-ID: <124168.rc647755178@nixpkgs.nixlore.dev>
In-Reply-To: <124168.patch.bf2a58483d07@nixpkgs.nixlore.dev>
References: <124168@nixpkgs.nixlore.dev> <124168.patch.bf2a58483d07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124168#discussion_r647755178
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/retro-gtk/default.nix b/pkgs/development/libraries/retro-gtk/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    meson cmake pkg-config vala gtk-doc ninja
> +  ];
> +
> +  buildInputs = [
> +     epoxy glib gtk3 libpulseaudio libsamplerate gobject-introspection

Why is `gobject-introspection` even needed? If just for generating introspection, it should likely go to `nativeBuildInputs`.
