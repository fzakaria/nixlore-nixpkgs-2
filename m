From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef-statusnotifier-plugin: init at 1.6
Date: Fri, 23 Jul 2021 10:01:12 +0000
Message-ID: <130534.rc675451187@nixpkgs.nixlore.dev>
In-Reply-To: <130534.rc675433331@nixpkgs.nixlore.dev>
References: <130534@nixpkgs.nixlore.dev> <130534.rc675433331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130534#discussion_r675451187
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix b/pkgs/applications/audio/deadbeef/plugins/statusnotifier.nix
> @@ -0,0 +1,37 @@
> +{ lib, stdenv, fetchurl, pkg-config, deadbeef, gtk3, perl, libdbusmenu-glib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "deadbeef-statusnotifier-plugin";
> +  version = "1.6";
> +
> +  src = fetchurl {

Done.
