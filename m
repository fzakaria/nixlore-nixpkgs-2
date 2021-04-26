From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gurobi: 8.1.0 -> 9.1.2
Date: Mon, 26 Apr 2021 00:41:28 +0000
Message-ID: <120525.rc619909124@nixpkgs.nixlore.dev>
In-Reply-To: <120525.patch.e76cb06a99d2@nixpkgs.nixlore.dev>
References: <120525@nixpkgs.nixlore.dev> <120525.patch.e76cb06a99d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120525#discussion_r619909124
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gurobi/default.nix b/pkgs/applications/science/math/gurobi/default.nix
> @@ -1,20 +1,20 @@
> [...]
> +  majorVersion = "9.1";
>  in stdenv.mkDerivation rec {
>    pname = "gurobi";
> -  version = "${majorVersion}.0";
> +  version = "${majorVersion}.2";
>  
>    src = with lib; fetchurl {
>      url = "http://packages.gurobi.com/${versions.majorMinor version}/gurobi${version}_linux64.tar.gz";

```suggestion
    url = "https://packages.gurobi.com/${versions.majorMinor version}/gurobi${version}_linux64.tar.gz";
```
