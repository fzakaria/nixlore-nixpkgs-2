From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutter: fix build
Date: Mon, 12 Apr 2021 21:01:53 +0000
Message-ID: <119205.rc611952075@nixpkgs.nixlore.dev>
In-Reply-To: <119205.patch.bedbc7ff002e@nixpkgs.nixlore.dev>
References: <119205@nixpkgs.nixlore.dev> <119205.patch.bedbc7ff002e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119205#discussion_r611952075
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/mutter/default.nix b/pkgs/desktops/gnome-3/core/mutter/default.nix
> @@ -84,6 +87,7 @@ let self = stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      desktop-file-utils
>      gettext
> +    mesa # needed for gbm

Looks like gbm might be separated out of mesa in the future https://github.com/NixOS/nixpkgs/pull/118479
