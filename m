From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/45] pythonPackages: use latest qt version instead of 5.14
Date: Wed, 07 Oct 2020 13:56:43 +0000
Message-ID: <99956.rc501033525@nixpkgs.nixlore.dev>
In-Reply-To: <99956.patch.dfcde0341f57@nixpkgs.nixlore.dev>
References: <99956@nixpkgs.nixlore.dev> <99956.patch.dfcde0341f57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99956#discussion_r501033525
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10213,10 +10213,9 @@ in
>    python3Packages = python3.pkgs;
>  
>    pythonInterpreters = callPackage ./../development/interpreters/python {
> -    # Overrides that apply to all Python interpreters
> +    # Overrides that apply to all Python interpreters and their packages
> +    # Generally, this should be avoided.

:green_heart:
