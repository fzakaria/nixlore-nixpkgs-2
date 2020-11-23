From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:15:01 +0000
Message-ID: <104662.rc528660802@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528660802
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/imwheel/default.nix b/pkgs/tools/X11/imwheel/default.nix
> @@ -1,10 +1,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "imwheel-1.0.0pre12";
> +  pname = "imwheel";
> +  version = "1.0.0pre12";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/imwheel/${name}.tar.gz";
> +    url = "mirror://sourceforge/imwheel/${pname}-${version}.tar.gz";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${version}.tar.gz";
```
