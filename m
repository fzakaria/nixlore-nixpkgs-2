From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wayfire-plugins-extra: init at 0.7.5; wayfire: refactor
Date: Fri, 21 Jul 2023 13:25:53 +0000
Message-ID: <236041.rc1270674975@nixpkgs.nixlore.dev>
In-Reply-To: <236041.patch.732d177c0c58@nixpkgs.nixlore.dev>
References: <236041@nixpkgs.nixlore.dev> <236041.patch.732d177c0c58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236041#discussion_r1270674975
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix b/pkgs/applications/window-managers/wayfire/wayfire-plugins-extra.nix
> @@ -0,0 +1,56 @@
> [...]
> +, wf-config
> +, gtkmm3
> +, gtk-layer-shell
> +, libxkbcommon
> +, xorg
> +}:
> +
> +stdenv.mkDerivation rec {

Please use `finalAttrs` format:
```suggestion
stdenv.mkDerivation (finalAttrs: {
```
