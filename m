From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovide: fix build on darwin
Date: Tue, 16 Nov 2021 19:26:25 +0000
Message-ID: <146052.rc750593712@nixpkgs.nixlore.dev>
In-Reply-To: <146052.patch.0de84bfa7496@nixpkgs.nixlore.dev>
References: <146052@nixpkgs.nixlore.dev> <146052.patch.0de84bfa7496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146052#discussion_r750593712
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/neovide/default.nix b/pkgs/applications/editors/neovim/neovide/default.nix
> @@ -20,7 +20,18 @@
>  , stdenv
>  , enableWayland ? stdenv.isLinux
>  , wayland
> +, xcbuild
>  , xorg
> +# Apple frameworks

I think it is more common to pass the package darwin.
