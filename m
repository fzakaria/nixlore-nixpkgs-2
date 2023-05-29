From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dk: init at 1.9
Date: Mon, 29 May 2023 03:32:57 +0000
Message-ID: <234680.rc1208809269@nixpkgs.nixlore.dev>
In-Reply-To: <234680.patch.5d77aadccd12@nixpkgs.nixlore.dev>
References: <234680@nixpkgs.nixlore.dev> <234680.patch.5d77aadccd12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234680#discussion_r1208809269
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dk/default.nix b/pkgs/applications/window-managers/dk/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  makeFlags = [ "PREFIX=$(out)" "SES=$(out)/share/xsessions" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = with lib; {
> +    homepage = "https://bitbucket.org/natemaia/dk";
> +    description = "A list based tiling window manager in the vein of dwm, bspwm, and xmonad.";

```suggestion
    description = "A list based tiling window manager in the vein of dwm, bspwm, and xmonad";
```
