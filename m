From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datefmt: init at 0.2.1
Date: Mon, 06 Dec 2021 15:18:44 +0000
Message-ID: <148822.rc763103635@nixpkgs.nixlore.dev>
In-Reply-To: <148822.patch.e102ec2c5de2@nixpkgs.nixlore.dev>
References: <148822@nixpkgs.nixlore.dev> <148822.patch.e102ec2c5de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148822#discussion_r763103635
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/datefmt/default.nix b/pkgs/tools/misc/datefmt/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, stdenv, fetchurl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "datefmt";
> +  version = "0.2.1";
> +
> +  src = fetchurl {
> +    url = "http://cdn.jb55.com/tarballs/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "http://cdn.jb55.com/tarballs/datefmt/datefmt-${version}.tar.gz";
```
There's really no need to substitute the name everywhere, makes it only harder to read imo
