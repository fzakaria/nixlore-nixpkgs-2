From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 06:40:38 +0000
Message-ID: <132856.rc683985662@nixpkgs.nixlore.dev>
In-Reply-To: <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev> <132856.patch.9571253f58df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#discussion_r683985662
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -0,0 +1,129 @@
> [...]
> + else stdenv.mkDerivation)
> +
> +(rec {
> +  pname = "guile";
> +  version = "3.0.7";
> +
> +  src = fetchurl {
> +    url = "mirror://gnu/${pname}/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://gnu/guile/guile-${version}.tar.xz";
```
