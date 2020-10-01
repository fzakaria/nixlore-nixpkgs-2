From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pillowfight: fix description
Date: Thu, 01 Oct 2020 06:21:29 +0000
Message-ID: <99218.rc498007462@nixpkgs.nixlore.dev>
In-Reply-To: <99218.patch.c7f1df80a4c0@nixpkgs.nixlore.dev>
References: <99218@nixpkgs.nixlore.dev> <99218.patch.c7f1df80a4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99218#discussion_r498007462
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillowfight/default.nix b/pkgs/development/python-modules/pillowfight/default.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [ pillow ];
>  
>    meta = with stdenv.lib; {
> -    description = "Pillow Fight";
> +    description = "Eases the transition from PIL to Pillow for Python packages.";

https://nixos.org/manual/nixpkgs/stable/#sec-standard-meta-attributes
```suggestion
    description = "Eases the transition from PIL to Pillow for Python packages";
```
