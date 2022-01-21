From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blop-plugins: init at 0.2.8
Date: Fri, 21 Jan 2022 03:22:44 +0000
Message-ID: <152820.rc789325263@nixpkgs.nixlore.dev>
In-Reply-To: <152820.patch.97324536200d@nixpkgs.nixlore.dev>
References: <152820@nixpkgs.nixlore.dev> <152820.patch.97324536200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152820#discussion_r789325263
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/blop-plugins/default.nix b/pkgs/applications/audio/blop-plugins/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, stdenv, fetchurl, ladspa-sdk, pkgs, ... }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "blop-plugins";
> +  version = "0.2.8";
> +
> +  src = fetchurl {
> +    url = "http://prdownloads.sourceforge.net/blop/blop-${version}.tar.gz?download";

```suggestion
    url = "mirror://sourceforge/blop/blop-${version}.tar.gz";
```
