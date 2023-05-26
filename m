From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyload-ng: init at 0.5.0b3.dev72
Date: Fri, 26 May 2023 12:19:08 +0000
Message-ID: <233100.rc1206701931@nixpkgs.nixlore.dev>
In-Reply-To: <233100.patch.9a504477dc81@nixpkgs.nixlore.dev>
References: <233100@nixpkgs.nixlore.dev> <233100.patch.9a504477dc81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233100#discussion_r1206701931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1380,7 +1380,7 @@ mapAliases ({
>    pybitmessage = throw "pybitmessage was removed from nixpkgs as it is stuck on python2"; # Added 2022-01-01
>    pyext = throw "pyext was removed because it does not support python 3.11, is upstream unmaintained and was unused"; # Added 2022-11-21
>    pygmentex = texlive.bin.pygmentex; # Added 2019-12-15
> -  pyload = throw "pyload has been removed from nixpkgs, as it was unmaintained"; # Added 2021-03-21
> +  pyload = throw "pyload has been removed from nixpkgs. Use pyload-ng instead."; # Edited to mention pyload-ng 2023-05-24

```suggestion
  pyload = throw "pyload has been removed from nixpkgs. Use pyload-ng instead."; # Added 2021-03-21
```
the comment is just that we know when we can remove the alias
