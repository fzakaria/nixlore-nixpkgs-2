From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trinsic-cli: init at 1.1.0
Date: Thu, 18 Nov 2021 12:40:40 +0000
Message-ID: <146458.rc752202363@nixpkgs.nixlore.dev>
In-Reply-To: <146458.patch.d87cb1d3c8e4@nixpkgs.nixlore.dev>
References: <146458@nixpkgs.nixlore.dev> <146458.patch.d87cb1d3c8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146458#discussion_r752202363
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trinsic-cli/default.nix b/pkgs/tools/admin/trinsic-cli/default.nix
> @@ -0,0 +1,42 @@
> +{ lib, stdenv, rustPlatform, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "trinsic-cli";
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/trinsic-id/sdk/releases/download/v${version}/${pname}-1.1.2.tar.gz";

Is there anything the release tarball offers over the raw source? Also, do you happen to know what the -nix tarball is?
