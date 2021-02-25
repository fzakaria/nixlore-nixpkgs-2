From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwl: 0.1 -> 0.2
Date: Thu, 25 Feb 2021 13:51:02 +0000
Message-ID: <114358.rc582847052@nixpkgs.nixlore.dev>
In-Reply-To: <114358.patch.7dc5a5c96c13@nixpkgs.nixlore.dev>
References: <114358@nixpkgs.nixlore.dev> <114358.patch.7dc5a5c96c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114358#discussion_r582847052
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/dwl/default.nix b/pkgs/applications/window-managers/dwl/default.nix
> @@ -15,27 +16,32 @@
> [...]
>      libxcb
>      libxkbcommon
>      wayland
>      wayland-protocols
>      wlroots
> -  ] ++ lib.optionals enable-xwayland [ xwayland libX11 ];
> +  ] ++ lib.optionals enable-xwayland [
> +  libX11

```suggestion
    libX11
```
