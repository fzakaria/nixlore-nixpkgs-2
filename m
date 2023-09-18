From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commonsBcel: 6.6.1 -> 6.7.0
Date: Mon, 18 Sep 2023 14:49:11 +0000
Message-ID: <255713.rc1328849349@nixpkgs.nixlore.dev>
In-Reply-To: <255713.patch.8a9c13ddd8ab@nixpkgs.nixlore.dev>
References: <255713@nixpkgs.nixlore.dev> <255713.patch.8a9c13ddd8ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255713#discussion_r1328849349
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/commons/bcel/default.nix b/pkgs/development/libraries/java/commons/bcel/default.nix
> @@ -1,12 +1,12 @@
> [...]
> -  version = "6.6.1";
> +  version = "6.7.0";
>    pname = "commons-bcel";
>  
>    src = fetchurl {
>      url    = "mirror://apache/commons/bcel/binaries/bcel-${version}-bin.tar.gz";
> -    sha256 = "sha256-bwbERZqnmXD2LzGilDZYsr7BPQoTeZDwDU/8/AjAdP4=";
> +    sha256 = "sha256-0b7iXp2iTwqcgI3IE3/Px/5mLT06yV6u5HdYboux6i4=";

```suggestion
    hash = "sha256-0b7iXp2iTwqcgI3IE3/Px/5mLT06yV6u5HdYboux6i4=";
```
just a nitpick
