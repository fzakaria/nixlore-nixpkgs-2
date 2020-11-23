From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:05:12 +0000
Message-ID: <104662.rc528655541@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528655541
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/ed/default.nix b/pkgs/applications/editors/ed/default.nix
> @@ -7,11 +7,11 @@
> [...]
>  stdenv.mkDerivation (rec {
> -  name = "ed-${version}";
> +  pname = "ed";
>    version = "1.16";
>  
>    src = fetchurl {
> -    url = "mirror://gnu/ed/${name}.tar.lz";
> +    url = "mirror://gnu/ed/${pname}-${version}.tar.lz";

```suggestion
    url = "mirror://gnu/${pname}/${pname}-${version}.tar.lz";
```
