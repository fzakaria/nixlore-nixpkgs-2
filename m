From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dirdiff: init at 2.1
Date: Mon, 15 Feb 2021 08:31:30 +0000
Message-ID: <113177.rc576015643@nixpkgs.nixlore.dev>
In-Reply-To: <113177.patch.fabe4e78acf6@nixpkgs.nixlore.dev>
References: <113177@nixpkgs.nixlore.dev> <113177.patch.fabe4e78acf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113177#discussion_r576015643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dirdiff/default.nix b/pkgs/tools/text/dirdiff/default.nix
> @@ -0,0 +1,39 @@
> +{ fetchurl, lib, stdenv, tcl, tk }:
> +stdenv.mkDerivation {
> +  pname = "dirdiff";
> +  version = "2.1";
> +
> +  src = fetchurl {
> +    url = "https://www.samba.org/ftp/paulus/dirdiff-2.1.tar.gz";

```suggestion
    url = "https://www.samba.org/ftp/paulus/dirdiff-${version}.tar.gz";
```
