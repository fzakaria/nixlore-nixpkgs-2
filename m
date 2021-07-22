From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvirt: 7.0.0 -> 7.7.0
Date: Thu, 22 Jul 2021 09:36:22 +0000
Message-ID: <130805.rc674644576@nixpkgs.nixlore.dev>
In-Reply-To: <130805.rc673514468@nixpkgs.nixlore.dev>
References: <130805@nixpkgs.nixlore.dev> <130805.rc673514468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130805#discussion_r674644576
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -32,19 +32,19 @@ let
> [...]
>      if buildFromTarball then
>        fetchurl {
>          url = "https://libvirt.org/sources/${pname}-${version}.tar.xz";
> -        sha256 = "12fxkpy7j2qhfxypw9jg3bzdd9xx6vf6x96iy5kjihh89n236f6a";
> +        sha256 = "sha256-uKEu9zSg6HrHx7yb8H25Yvt8r6yAGcXVTGNCZc+CDNY=";
>        }
>      else
>        fetchgit {

I added those options in #131047
