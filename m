From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xwayland: 1.20.10 -> 21.1.1
Date: Tue, 27 Apr 2021 05:52:27 +0000
Message-ID: <115552.rc620886159@nixpkgs.nixlore.dev>
In-Reply-To: <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
References: <115552@nixpkgs.nixlore.dev> <115552.patch.c7ddfc0760ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115552#discussion_r620886159
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/xwayland.nix b/pkgs/servers/x11/xorg/xwayland.nix
> @@ -1,40 +1,100 @@
> [...]
> -  '';
> -
> -  meta = {
> +  meta = with lib; {
>      description = "An X server for interfacing X11 apps with the Wayland protocol";
>      homepage = "https://wayland.freedesktop.org/xserver.html";
>      license = licenses.mit;
> +    maintainer = with maintainers; [ emantor ];

```suggestion
    maintainer = with maintainer; [ emantor ];
```
