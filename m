From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_hop:_2.5.1_=E2=86=92_3.3.0?=
Date: Sun, 13 Sep 2020 21:23:56 +0000
Message-ID: <97887.rc487579058@nixpkgs.nixlore.dev>
In-Reply-To: <97887.rc487548635@nixpkgs.nixlore.dev>
References: <97887@nixpkgs.nixlore.dev> <97887.rc487548635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97887#discussion_r487579058
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/hop/default.nix b/pkgs/development/compilers/hop/default.nix
> @@ -1,21 +1,21 @@
> [...]
>    '';
>  
> +  buildInputs = [ bigloo ];
> +
>    configureFlags = [
>      "--bigloo=${bigloo}/bin/bigloo"
> -    "--bigloolibdir=${bigloo}/lib/bigloo/4.1a/"
> +    "--bigloolibdir=${bigloo}/lib/bigloo/4.3h/"

Dude, extracting the version number from a package's `name` is the standard way of doing it (that's why there's a `parseDrvName` function in `builtins`) and we "guess" directory names from version numbers every time we use `python.sitePackages` (everywhere) - but you're the maintainer...
