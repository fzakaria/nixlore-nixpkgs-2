From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sd-mux-ctrl: init at 2020-02-17
Date: Sat, 29 Aug 2020 00:44:56 +0000
Message-ID: <94416.rc479585783@nixpkgs.nixlore.dev>
In-Reply-To: <94416.rc479582584@nixpkgs.nixlore.dev>
References: <94416@nixpkgs.nixlore.dev> <94416.rc479582584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94416#discussion_r479585783
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sd-mux-ctrl/default.nix b/pkgs/tools/misc/sd-mux-ctrl/default.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, fetchgit, cmake, pkgconfig, libftdi1, popt}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "sd-mux-ctrl";

Thank you for the context, Ill keep that in mind for the future
