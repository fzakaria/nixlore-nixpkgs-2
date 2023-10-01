From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: compatibility with 23.05 config
Date: Sun, 01 Oct 2023 13:59:33 +0000
Message-ID: <258361.rc1342140490@nixpkgs.nixlore.dev>
In-Reply-To: <258361.patch.6b66e2fc9cd0@nixpkgs.nixlore.dev>
References: <258361@nixpkgs.nixlore.dev> <258361.patch.6b66e2fc9cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258361#discussion_r1342140490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -109,7 +109,7 @@
>  
>  - `pass` now does not contain `password-store.el`.  Users should get `password-store.el` from Emacs lisp package set `emacs.pkgs.password-store`.
>  
> -- `services.knot` now supports `.settings` from RFC42.  The change is not 100% compatible with the previous `.extraConfig`.
> +- `services.knot` now supports `.settings` from RFC42.  The previous `.extraConfig` still works the same, but it throws a warning now.

```suggestion
- `services.knot` now supports `.settings` from RFC42. The previous `.extraConfig` still works the same, but it displays a warning now.
```
we should avoid throw here as it could confuse people.
