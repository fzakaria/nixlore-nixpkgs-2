From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] last-resort: init at 13.001
Date: Wed, 28 Apr 2021 12:38:46 +0000
Message-ID: <120729.rc622136958@nixpkgs.nixlore.dev>
In-Reply-To: <120729.rc622122215@nixpkgs.nixlore.dev>
References: <120729@nixpkgs.nixlore.dev> <120729.rc622122215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120729#discussion_r622136958
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/last-resort/default.nix b/pkgs/data/fonts/last-resort/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchurl }:
> +
> +let
> +  version = "13.001";
> +in fetchurl {
> +  name = "last-resort-${version}";

The attr, pname and directory should in most cases match each other except if a suffix/prefix was added for a variant or there is another compelling reason to name it differently. For example the Prometheus exporters are all named in the same pattern despite some of them having a different name in the sources/repositories.
