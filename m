From: "skykanin" <skykanin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord: Init at 0.0.4
Date: Tue, 30 Jun 2020 15:19:22 +0000
Message-ID: <91738.rc447767162@nixpkgs.nixlore.dev>
In-Reply-To: <91738.rc447728139@nixpkgs.nixlore.dev>
References: <91738@nixpkgs.nixlore.dev> <91738.rc447728139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91738#discussion_r447767162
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

if I comment out that line I get ```install: target '/nix/store/bwq8pglciwwqmyq3d0cyh1c7hsi7ni4s-gtkcord-0.0.4/share/applications/' is not a directory: No such file or directory```
