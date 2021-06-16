From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autoconf: use pname & version instead of name
Date: Wed, 16 Jun 2021 15:49:21 +0000
Message-ID: <127059.rc652822259@nixpkgs.nixlore.dev>
In-Reply-To: <127059.patch.e81a4c282801@nixpkgs.nixlore.dev>
References: <127059@nixpkgs.nixlore.dev> <127059.patch.e81a4c282801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127059#discussion_r652822259
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autoconf/default.nix b/pkgs/development/tools/misc/autoconf/default.nix
> @@ -6,10 +6,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "autoconf-2.71";
> +  pname = "autoconf";
> +  version = "2.71";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/autoconf/${name}.tar.xz";
> +    url = "mirror://gnu/autoconf/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://gnu/autoconf/autoconf-${version}.tar.xz";
```
