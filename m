From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nzyme: init at 1.1.1
Date: Wed, 13 Oct 2021 14:34:40 +0000
Message-ID: <141480.rc728130891@nixpkgs.nixlore.dev>
In-Reply-To: <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
References: <141480@nixpkgs.nixlore.dev> <141480.patch.7afe5467b68c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141480#discussion_r728130891
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/nzyme/default.nix b/pkgs/servers/web-apps/nzyme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +
> +{ stdenv, lib, fetchurl, jre }:
> +stdenv.mkDerivation rec {
> +    pname = "nzyme";
> +    version = "1.1.1";
> +
> +    builder = ./builder.sh;

where is `builder.sh` ?
