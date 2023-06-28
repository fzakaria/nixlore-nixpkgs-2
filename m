From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcodes: 1.3.0 -> 1.4.1
Date: Wed, 28 Jun 2023 12:04:32 +0000
Message-ID: <240307.rc1245110654@nixpkgs.nixlore.dev>
In-Reply-To: <240307.patch.7ea23237d1ae@nixpkgs.nixlore.dev>
References: <240307@nixpkgs.nixlore.dev> <240307.patch.7ea23237d1ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240307#discussion_r1245110654
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcodes/default.nix b/pkgs/development/tools/xcodes/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "xcodes";
> -  version = "1.3.0";
> +  version = "1.4.1";
>  
>    src = fetchurl {
>      url = "https://github.com/XcodesOrg/xcodes/releases/download/${finalAttrs.version}/xcodes.zip";
> -    hash = "sha256:0cqb0gfb80xrnm4fipr46kbzqz2kicc13afhdxkbifzm4k83any5";
> +    hash = "sha256:1ff2ayx7hig1aamqpzg72gn2rdf6vp49amsbykv4az4dxbcwbm9y";

```suggestion
    hash = "sha256-1ff2ayx7hig1aamqpzg72gn2rdf6vp49amsbykv4az4dxbcwbm9y";
```
