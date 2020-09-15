From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-passwordsafe: init at 3.99.2
Date: Tue, 15 Sep 2020 15:19:33 +0000
Message-ID: <98044.rc488753314@nixpkgs.nixlore.dev>
In-Reply-To: <98044.rc488731191@nixpkgs.nixlore.dev>
References: <98044@nixpkgs.nixlore.dev> <98044.rc488731191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98044#discussion_r488753314
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/passwordsafe/default.nix b/pkgs/applications/misc/passwordsafe/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +    gtk3
> +    glib
> +    gnome3.adwaita-icon-theme
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    pygobject3
> +    libkeepass

Yes, it looks like pykeepass is the successor and libkeepass is deprecated, thanks
