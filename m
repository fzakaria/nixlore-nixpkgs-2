From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add yex-lang language interpreter
Date: Sat, 15 Jan 2022 21:16:01 +0000
Message-ID: <154155.rc785352816@nixpkgs.nixlore.dev>
In-Reply-To: <154155.patch.e56c5170923a@nixpkgs.nixlore.dev>
References: <154155@nixpkgs.nixlore.dev> <154155.patch.e56c5170923a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154155#discussion_r785352816
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34245,4 +34245,6 @@ with pkgs;
>    };
>  
>    zthrottle = callPackage ../tools/misc/zthrottle { };
> +

Why did you put this at the end of the file? It makes more sense to put under the `### DEVELOPMENT/INTERPRETERS` on the file.

Did you ever read the first lines of `all-packages.nix`?

```nix
/* The top-level package collection of nixpkgs.
 * It is sorted by categories corresponding to the folder names
 * in the /pkgs folder. . . . 
```
