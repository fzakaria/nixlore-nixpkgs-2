From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nifi: init at 1.16.0
Date: Wed, 03 Nov 2021 15:51:58 +0000
Message-ID: <143878.rc742084808@nixpkgs.nixlore.dev>
In-Reply-To: <143878@nixpkgs.nixlore.dev>
References: <143878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143878#discussion_r742084808
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nifi/default.nix b/pkgs/servers/nifi/default.nix
> @@ -0,0 +1,40 @@
> +{ lib, stdenv, fetchurl, makeWrapper, jre8 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "nifi";
> +  version = "1.14.0";
> +
> +  src = fetchurl {
> +    url = "https://dlcdn.apache.org/${pname}/${version}/${pname}-${version}-bin.tar.gz";

```suggestion
    url = "https://dlcdn.apache.org/nifi/${version}/nifi-${version}-bin.tar.gz";
```
