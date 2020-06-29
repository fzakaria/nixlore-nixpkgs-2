From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Mon, 29 Jun 2020 22:16:04 +0000
Message-ID: <91738.rc447287228@nixpkgs.nixlore.dev>
In-Reply-To: <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r447287228
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +		icon = "gtkcord3";
> +		categories = "GTK;GNOME;Chat;";
> +	};
> +
> +	preFixup = ''
> +		mkdir -p $out/share/icons/hicolor/256x256/apps/ $out/share/applications/
> +		# Install the desktop file
> +		cp "${desktopFile}"/share/applications/* $out/share/applications/

You can use `install` command to create the directory as needed.
