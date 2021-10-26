From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: init at 0.2.0
Date: Tue, 26 Oct 2021 19:53:51 +0000
Message-ID: <143037.rc736870903@nixpkgs.nixlore.dev>
In-Reply-To: <143037.patch.d561156d719f@nixpkgs.nixlore.dev>
References: <143037@nixpkgs.nixlore.dev> <143037.patch.d561156d719f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143037#discussion_r736870903
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -0,0 +1,43 @@
> +{ lib
> +, rustPlatform
> +, fetchFromGitHub
> +, pkg-config
> +, gtk3
> +, withWayland ? false

```suggestion
```
we always want to build it with wayland support, so that you don't need to recompile it to use it under wayland.
