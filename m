From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-subtitles: init at 1.7.2
Date: Fri, 21 Aug 2020 07:16:20 +0000
Message-ID: <95098.rc474458893@nixpkgs.nixlore.dev>
In-Reply-To: <95098.rc473248558@nixpkgs.nixlore.dev>
References: <95098@nixpkgs.nixlore.dev> <95098.rc473248558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95098#discussion_r474458893
X-GitHub-Login: dasj19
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

This is an older release. The code in the master branch has been through some major refactoring, so the 1.6 release might not adhere to that page.
