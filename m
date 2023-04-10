From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin.dde-file-manager: init at 6.0.13
Date: Mon, 10 Apr 2023 09:56:45 +0000
Message-ID: <225534.rc1161596847@nixpkgs.nixlore.dev>
In-Reply-To: <225534.patch.0ede6b972e70@nixpkgs.nixlore.dev>
References: <225534@nixpkgs.nixlore.dev> <225534.patch.0ede6b972e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225534#discussion_r1161596847
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-file-manager/default.nix b/pkgs/desktops/deepin/core/dde-file-manager/default.nix
> @@ -0,0 +1,178 @@
> [...]
> +    wrapQtAppsHook
> +    wrapGAppsHook
> +  ];
> +  dontWrapGApps = true;
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "chore: [cmake] use CMAKE_INSTALL_SYSCONFDIR";

Would you please change the names to be more like filenames? Thanks!
