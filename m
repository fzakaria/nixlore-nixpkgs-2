From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Wed, 19 Aug 2020 18:49:40 +0000
Message-ID: <95098.rc473248558@nixpkgs.nixlore.dev>
In-Reply-To: <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.patch.6d693982a76d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r473248558
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gnome-subtitles/default.nix b/pkgs/applications/video/gnome-subtitles/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    sha256 = "1crmmcx32i6ca7dlr3xhnc7vgv9jhlpwh6hxhv2fl1x1zbasf42z";
> +  };
> +
> +  nativeBuildInputs = [
> +    wrapGAppsHook
> +    autoreconfHook
> +    mono
> +    intltool

Did this still not went through https://wiki.gnome.org/Initiatives/GnomeGoals/GettextMigration?
