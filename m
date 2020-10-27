From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add package wmderland
Date: Tue, 27 Oct 2020 18:23:48 +0000
Message-ID: <101852.rc512929804@nixpkgs.nixlore.dev>
In-Reply-To: <101852.rc512892430@nixpkgs.nixlore.dev>
References: <101852@nixpkgs.nixlore.dev> <101852.rc512892430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101852#discussion_r512929804
X-GitHub-Login: sikmir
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

Well, add `unstable-` prefix to version at least.
