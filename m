From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal-next: init at unstable-2022-07-10
Date: Mon, 25 Jul 2022 20:34:15 +0000
Message-ID: <182862.rc929275362@nixpkgs.nixlore.dev>
In-Reply-To: <182862.patch.a6f00d8fdd84@nixpkgs.nixlore.dev>
References: <182862@nixpkgs.nixlore.dev> <182862.patch.a6f00d8fdd84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182862#discussion_r929275362
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/fractal-next/default.nix b/pkgs/applications/networking/instant-messengers/fractal-next/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +, libshumate
> +, wrapGAppsHook4
> +, gobject-introspection
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "fractal-next";
> +  version = "837b56978474fe512469805844b8ee234587499a";

```suggestion
  version = "unstable-2022-07-10";
```
