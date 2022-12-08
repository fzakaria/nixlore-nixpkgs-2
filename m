From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dmenu-rs: add package
Date: Thu, 08 Dec 2022 01:17:44 +0000
Message-ID: <200977.rc1042828568@nixpkgs.nixlore.dev>
In-Reply-To: <200977.rc1042696124@nixpkgs.nixlore.dev>
References: <200977@nixpkgs.nixlore.dev> <200977.rc1042696124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200977#discussion_r1042828568
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dmenu-rs/default.nix b/pkgs/applications/misc/dmenu-rs/default.nix
> @@ -0,0 +1,103 @@
> [...]
> +, xvfb-run
> +}:
> +
> +# The dmenu-rs package has extensive plugin support. However, this derivation
> +# only builds the package with the default set of plugins. If you'd like to
> +# further customize dmenu-rs you can build it from the source.
> +# See: https://github.com/Shizcow/dmenu-rs#plugins
> +stdenv.mkDerivation rec {

@AndersonTorres This package uses its own `make`-based build system that calls `cargo` itself.
