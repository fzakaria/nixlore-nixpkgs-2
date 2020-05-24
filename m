From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Librem 5 phone packages
Date: Sun, 24 May 2020 13:55:00 +0000
Message-ID: <88767.rc429639259@nixpkgs.nixlore.dev>
In-Reply-To: <88767.rc429635397@nixpkgs.nixlore.dev>
References: <88767@nixpkgs.nixlore.dev> <88767.rc429635397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88767#discussion_r429639259
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/squeekboard/default.nix b/pkgs/applications/misc/squeekboard/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +
> +  buildInputs = [
> +    glib.dev
> +    gtk3.dev
> +    gnome3.gnome-desktop
> +    wayland
> +    wayland-protocols
> +    libcroco

Yup. I recommend cloning the repositories locally and using `src = /path/to/local/checkout;` when packaging.
