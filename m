From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] layan-gtk-theme: init at 2021-06-30
Date: Tue, 13 Jul 2021 22:37:18 +0000
Message-ID: <130064.rc669155500@nixpkgs.nixlore.dev>
In-Reply-To: <130064.patch.b370ae2fe601@nixpkgs.nixlore.dev>
References: <130064@nixpkgs.nixlore.dev> <130064.patch.b370ae2fe601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130064#discussion_r669155500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/layan-gtk-theme/default.nix b/pkgs/data/themes/layan-gtk-theme/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    ./install.sh -d $out/share/themes -n Layan
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "A flat Material Design theme for GTK 3, GTK 2 and Gnome-Shell.";
> +    homepage = "https://github.com/vinceliuice/Layan-gtk-theme";
> +    license = licenses.gpl3;

Do you know if the license is gpl3Only or gpl3Plus?
