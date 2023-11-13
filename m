From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dk: init at 1.9
Date: Mon, 13 Nov 2023 15:31:23 +0000
Message-ID: <234680.rc1391276455@nixpkgs.nixlore.dev>
In-Reply-To: <234680.rc1208808893@nixpkgs.nixlore.dev>
References: <234680@nixpkgs.nixlore.dev> <234680.rc1208808893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234680#discussion_r1391276455
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dk/default.nix b/pkgs/applications/window-managers/dk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  meta = with lib; {
> +    homepage = "https://bitbucket.org/natemaia/dk";
> +    description = "A list based tiling window manager in the vein of dwm, bspwm, and xmonad.";
> +    license = licenses.x11;
> +    maintainers = with maintainers; [ _3JlOy-PYCCKUi ];
> +    platforms = platforms.linux;
> +  };

Why would you enforce that?
