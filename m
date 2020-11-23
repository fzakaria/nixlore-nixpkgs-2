From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 12:01:14 +0000
Message-ID: <104662.rc528653481@nixpkgs.nixlore.dev>
In-Reply-To: <104662.r536403028@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev> <104662.r536403028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#discussion_r528653481
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nootka/default.nix b/pkgs/applications/audio/nootka/default.nix
> @@ -3,10 +3,11 @@
> [...]
>  stdenv.mkDerivation rec {
> -  name = "nootka-1.4.7";
> +  pname = "nootka";
> +  version = "1.4.7";
>  
>    src = fetchurl {
> -    url = "mirror://sourceforge/nootka/${name}-source.tar.bz2";
> +    url = "mirror://sourceforge/nootka/${name}-${version}-source.tar.bz2";

```suggestion
    url = "mirror://sourceforge/${pname}/${pname}-${version}-source.tar.bz2";
```
