From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 06:40:27 +0000
Message-ID: <132856.rc683985529@nixpkgs.nixlore.dev>
In-Reply-To: <132856.patch.0a6fe0c3039c@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev> <132856.patch.0a6fe0c3039c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#discussion_r683985529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/2.2.nix b/pkgs/development/interpreters/guile/2.2.nix
> @@ -11,11 +22,11 @@
> [...]
>  (rec {
> -  name = "guile-${version}";
> +  pname = "guile";
>    version = "2.2.7";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/guile/${name}.tar.xz";
> +    url = "mirror://gnu/${pname}/${pname}-${version}.tar.xz";

```suggestion
    url = "mirror://gnu/guile/guile-${version}.tar.xz";
```
