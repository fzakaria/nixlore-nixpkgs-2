From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: cosmetical modifications
Date: Sun, 14 Feb 2021 23:07:05 +0000
Message-ID: <113149.rc575879270@nixpkgs.nixlore.dev>
In-Reply-To: <113149.patch.4d7b43a328ec@nixpkgs.nixlore.dev>
References: <113149@nixpkgs.nixlore.dev> <113149.patch.4d7b43a328ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113149#discussion_r575879270
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -59,8 +57,7 @@ mkDerivation rec {
>        setup/build.py
>  
>      # Remove unneeded files and libs
> -    rm -rf resources/calibre-portable.* \
> -           src/odf
> +    rm -rf src/odf resources/calibre-portable.*

```suggestion
    rm -r src/odf resources/calibre-portable.*
```
