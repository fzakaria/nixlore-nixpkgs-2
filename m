From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vgmstream: init at r1050-3738-g7cfa1f29
Date: Fri, 04 Jun 2021 14:50:36 +0000
Message-ID: <125492.rc645633794@nixpkgs.nixlore.dev>
In-Reply-To: <125492.rc644847897@nixpkgs.nixlore.dev>
References: <125492@nixpkgs.nixlore.dev> <125492.rc644847897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125492#discussion_r645633794
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vgmstream/default.nix b/pkgs/applications/audio/vgmstream/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, lib, fetchFromGitHub, cmake, pkg-config
> +, mpg123, ffmpeg, libvorbis, libao, jansson
> +}:
> +stdenv.mkDerivation rec {
> +  pname   = "vgmstream";
> +  version = "r1050-3738-g7cfa1f29";

I'm not sure what the policy/procedure for this is. There is one tag ([r1050-3448-g77cc431b](https://github.com/vgmstream/vgmstream/releases/tag/r1050-3448-g77cc431b)) we could use, but it's quite old.
