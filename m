From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] JXplorer: init at 3.3.1.2
Date: Thu, 11 May 2023 21:57:12 +0000
Message-ID: <210461.rc1191728752@nixpkgs.nixlore.dev>
In-Reply-To: <210461.patch.20060ea76978@nixpkgs.nixlore.dev>
References: <210461@nixpkgs.nixlore.dev> <210461.patch.20060ea76978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210461#discussion_r1191728752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/jxplorer/default.nix b/pkgs/applications/networking/jxplorer/default.nix
> @@ -0,0 +1,46 @@
> +{ lib, stdenv, fetchurl, makeDesktopItem, ant, jdk8 }:
> +
> +stdenv.mkDerivation rec {
> +  pname   = "jxplorer";
> +  version = "3.3.1.2";
> +
> +  src = fetchurl {
> +    url    = "https://github.com/pegacat/${pname}/releases/download/v${version}/${pname}-${version}-project.tar.bz2";

```suggestion
    url    = "https://github.com/pegacat/jxplorer/releases/download/v${version}/jxplorer-${version}-project.tar.bz2";
```
