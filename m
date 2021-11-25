From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] cinnamon: package and add default xapps, upgrade to latest
Date: Thu, 25 Nov 2021 03:08:17 +0000
Message-ID: <147080.rc756541326@nixpkgs.nixlore.dev>
In-Reply-To: <147080.rc756196572@nixpkgs.nixlore.dev>
References: <147080@nixpkgs.nixlore.dev> <147080.rc756196572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147080#discussion_r756541326
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cinnamon-session/default.nix b/pkgs/desktops/cinnamon/cinnamon-session/default.nix
> @@ -71,6 +73,7 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [
>      meson
>      ninja
> +    cmake

it seems like it's not explicitly necessary, so I'll remove that
