From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qtile: enable wayland backend
Date: Tue, 26 Oct 2021 12:20:40 +0000
Message-ID: <141866.rc736477057@nixpkgs.nixlore.dev>
In-Reply-To: <141866.patch.da437fc17024@nixpkgs.nixlore.dev>
References: <141866@nixpkgs.nixlore.dev> <141866.patch.da437fc17024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141866#discussion_r736477057
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/qtile/default.nix b/pkgs/applications/window-managers/qtile/default.nix
> @@ -47,6 +47,10 @@ let
>        psutil
>        pyxdg
>        pygobject3
> +    ] ++ lib.optionals enableWayland [

```suggestion
```
