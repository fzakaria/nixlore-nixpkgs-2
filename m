From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-hostname: init at 3.23
Date: Thu, 08 Sep 2022 19:23:13 +0000
Message-ID: <190312.rc966339776@nixpkgs.nixlore.dev>
In-Reply-To: <190312.r1101294954@nixpkgs.nixlore.dev>
References: <190312@nixpkgs.nixlore.dev> <190312.r1101294954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190312#discussion_r966339776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/debian-hostname/default.nix b/pkgs/tools/networking/debian-hostname/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, lib, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "debian-hostname";
> +  version = "3.23";
> +
> +  src = fetchurl {
> +    url = "http://deb.debian.org/debian/pool/main/h/hostname/hostname_${version}.tar.gz";

```suggestion
    url = "https://deb.debian.org/debian/pool/main/h/hostname/hostname_${version}.tar.gz";
```
