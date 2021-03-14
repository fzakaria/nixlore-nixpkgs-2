From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: improve Python section
Date: Sun, 14 Mar 2021 19:41:00 +0000
Message-ID: <116344.rc593950382@nixpkgs.nixlore.dev>
In-Reply-To: <116344.rc593949717@nixpkgs.nixlore.dev>
References: <116344@nixpkgs.nixlore.dev> <116344.rc593949717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116344#discussion_r593950382
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -1551,13 +1551,11 @@ In a `setup.py` or `setup.cfg` it is common to declare dependencies:
> [...]
> 
> -Following rules are desired to be respected:
> +The following rules are desired to be respected:
> 
>  * Python libraries are called from `python-packages.nix` and packaged with
>    `buildPythonPackage`. The expression of a library should be in
>    `pkgs/development/python-modules/<name>/default.nix`.
> -* Libraries in `pkgs/top-level/python-packages.nix` are sorted

It's a duplicate of the last bullet point.
