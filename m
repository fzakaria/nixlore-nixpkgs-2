From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs deps info
Date: Tue, 25 Apr 2023 11:15:44 +0000
Message-ID: <226870.rc1176366756@nixpkgs.nixlore.dev>
In-Reply-To: <226870.patch.47808af49502@nixpkgs.nixlore.dev>
References: <226870@nixpkgs.nixlore.dev> <226870.patch.47808af49502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226870#discussion_r1176366756
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -109,6 +114,7 @@ runCommand
>            done
>          }
>          mkdir -p $out/bin
> +        mkdir -p $out/share/info
>          mkdir -p $out/share/emacs/site-lisp

```suggestion
        mkdir -p $out/bin $out/share/info $out/share/emacs/site-lisp
```
