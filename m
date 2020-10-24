From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sbcl: 2.0.0 -> 2.0.8; add 2.0.9; lispPackages: regenerate
Date: Sat, 24 Oct 2020 11:36:22 +0000
Message-ID: <101544.rc511410619@nixpkgs.nixlore.dev>
In-Reply-To: <101544.patch.c4c06f5989c2@nixpkgs.nixlore.dev>
References: <101544@nixpkgs.nixlore.dev> <101544.patch.c4c06f5989c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101544#discussion_r511410619
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/README.txt b/pkgs/development/lisp-modules/README.txt
> @@ -1,7 +1,15 @@
>  Want to add a package?  There are 3 simple steps!
>  1. Add the needed system names to quicklisp-to-nix-systems.txt.
>  2. cd <path to quicklisp-to-nix-systems.txt> ; nix-shell --run 'quicklisp-to-nix .'
> +  You might want to specify also the --cacheSystemInfoDir and --cacheFaslDir
> +  parameters to preserve some data between runs. For example, it is very
> +  useful when you add new packages with native dependencies and fail to
> +  specify the native dependencies correctly the first time.
> +  (Might be nice to ensure the cache directoris exist)

```suggestion
  (Might be nice to ensure the cache directories exist)
```
