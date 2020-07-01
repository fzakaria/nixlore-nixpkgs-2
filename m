From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Wed, 01 Jul 2020 20:06:26 +0000
Message-ID: <91738.rc448589176@nixpkgs.nixlore.dev>
In-Reply-To: <91738.rc447728139@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.rc447728139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r448589176
X-GitHub-Login: skykanin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gtkcord/default.nix b/pkgs/applications/networking/instant-messengers/gtkcord/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +	  exec = "gtkcord3";
> +	  icon = "gtkcord3";
> +	  categories = "GTK;GNOME;Chat;";
> +  };
> +
> +	preFixup = ''
> +    # Create directory
> +    install -d $out/share/applications/

Thank you for the help, fixed both issues
