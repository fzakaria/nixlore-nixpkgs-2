From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome.baobab: use strictDeps
Date: Sat, 28 Aug 2021 20:34:51 +0000
Message-ID: <136058.rc697915127@nixpkgs.nixlore.dev>
In-Reply-To: <136058.patch.832e3f971ebf@nixpkgs.nixlore.dev>
References: <136058@nixpkgs.nixlore.dev> <136058.patch.832e3f971ebf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136058#discussion_r697915127
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/baobab/default.nix b/pkgs/desktops/gnome/core/baobab/default.nix
> @@ -26,24 +26,26 @@ stdenv.mkDerivation rec {
> [...]
> +  strictDeps = true;
> +
>    nativeBuildInputs = [
> +    desktop-file-utils
> +    gettext
> +    glib
> +    itstool
> +    libhandy

Could you add a comment why libhandy is here to the expression?
