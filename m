From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] xfce4-screensaver: init at 4.16.0
Date: Sun, 09 Jan 2022 08:33:20 +0000
Message-ID: <146665.rc780750255@nixpkgs.nixlore.dev>
In-Reply-To: <146665.rc754315118@nixpkgs.nixlore.dev>
References: <146665@nixpkgs.nixlore.dev> <146665.rc754315118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146665#discussion_r780750255
X-GitHub-Login: rkjnsn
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

Done.
