From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proverif: install emacs mode
Date: Fri, 27 Nov 2020 08:09:13 +0000
Message-ID: <105118.rc531439047@nixpkgs.nixlore.dev>
In-Reply-To: <105118.patch.8198461e1ed6@nixpkgs.nixlore.dev>
References: <105118@nixpkgs.nixlore.dev> <105118.patch.8198461e1ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105118#discussion_r531439047
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/proverif/default.nix b/pkgs/applications/science/logic/proverif/default.nix
> @@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
>      mkdir -p $out/bin
>      cp ./proverif      $out/bin
>      cp ./proveriftotex $out/bin
> +    mkdir -p $out/share/emacs/site-lisp
> +    cp emacs/proverif.el $out/share/emacs/site-lisp/

```suggestion
    install -D emacs/proverif.el $out/share/emacs/site-lisp/
```
I think so
