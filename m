From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hdr-plus: init at 2020-10-29
Date: Mon, 18 Jan 2021 15:24:22 +0000
Message-ID: <102922.rc559640801@nixpkgs.nixlore.dev>
In-Reply-To: <102922.rc531478735@nixpkgs.nixlore.dev>
References: <102922@nixpkgs.nixlore.dev> <102922.rc531478735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102922#discussion_r559640801
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hdr-plus/default.nix b/pkgs/applications/graphics/hdr-plus/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub
> +, cmake, halide
> +, libpng, libjpeg, libtiff, libraw
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hdr-plus-unstable";
> +  version = "2020-10-29";

I'm confused, where in the packaging guidelines does it say that? We have multiple packages in Nixpkgs with only 1 packaged version and "unstable" in the pname, some almost as recent as this PR: https://github.com/NixOS/nixpkgs/pull/101384#discussion_r510519152
