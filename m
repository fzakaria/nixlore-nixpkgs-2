From: "takagiy" <takagiy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Tue, 27 Oct 2020 18:08:48 +0000
Message-ID: <101852.rc512919273@nixpkgs.nixlore.dev>
In-Reply-To: <101852.rc512892430@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.rc512892430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r512919273
X-GitHub-Login: takagiy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wmderland/default.nix b/pkgs/applications/window-managers/wmderland/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, cmake, libX11, xorgproto }:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation {
> +  pname = "wmderland";
> +  version = "2020-07-17";

It seems that v1.0.4 is so behind from the latest commit and some major features already implemented (e.g. varying split ratio) are missing.
