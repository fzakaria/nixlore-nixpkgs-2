From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Wed, 01 Jul 2020 23:45:08 +0000
Message-ID: <91738.rc448671806@nixpkgs.nixlore.dev>
In-Reply-To: <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.patch.ad2da1a15fe3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r448671806
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    name = pname;
> +    desktopName = "gtkcord";
> +    exec = "gtkcord3";
> +    icon = "gtkcord3";
> +    categories = "GTK;GNOME;Chat;";
> +  };
> +
> +  preFixup = ''

This might be better as `postInstall` since it is installing files not setting up anything for fixup.
