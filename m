From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gstreamer-good: support cross-compilation
Date: Wed, 01 Jun 2022 17:58:01 +0000
Message-ID: <175647.rc887149049@nixpkgs.nixlore.dev>
In-Reply-To: <175647.rc886186648@nixpkgs.nixlore.dev>
References: <175647@nixpkgs.nixlore.dev> <175647.rc886186648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175647#discussion_r887149049
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
> @@ -57,13 +58,20 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [
>      pkg-config
>      python3
>      meson
>      ninja
>      gettext
>      nasm
> +    orc

Dropped. Thanks!
