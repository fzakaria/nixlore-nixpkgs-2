From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodulemd: 2.9.2 -> 2.12.0
Date: Thu, 11 Feb 2021 23:01:23 +0000
Message-ID: <112827.rc574885591@nixpkgs.nixlore.dev>
In-Reply-To: <112827.patch.7ca38f88fe85@nixpkgs.nixlore.dev>
References: <112827@nixpkgs.nixlore.dev> <112827.patch.7ca38f88fe85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112827#discussion_r574885591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libmodulemd/default.nix b/pkgs/development/libraries/libmodulemd/default.nix
> @@ -36,17 +36,6 @@ stdenv.mkDerivation rec {
>        src = ./glib-devdoc.patch;
>        glib_devdoc = glib.devdoc;
>      })
> -
> -    # Install pygobject overrides to our prefix instead of python3 one.
> -    # https://github.com/fedora-modularity/libmodulemd/pull/469
> -    (fetchpatch {

Please remove fetchpatch from inputs.
