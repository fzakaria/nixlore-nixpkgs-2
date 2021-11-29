From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] xfce4-screensaver: init at 4.16.0
Date: Mon, 29 Nov 2021 19:37:02 +0000
Message-ID: <146665.rc758677252@nixpkgs.nixlore.dev>
In-Reply-To: <146665.rc754315118@nixpkgs.nixlore.dev>
References: <146665@nixpkgs.nixlore.dev> <146665.rc754315118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146665#discussion_r758677252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix b/pkgs/desktops/xfce/applications/xfce4-screensaver/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  ];
> +
> +  configureFlags = [ "--without-console-kit" ];
> +
> +  makeFlags = [ "DBUS_SESSION_SERVICE_DIR=$(out)/etc" ];
> +
> +  meta =  {
> +    description = "Screensaver for Xfce";

> Should I add myself as a maintainer since I'm adding the package?

According to the contribution guide which you surely read completely you must do that.
