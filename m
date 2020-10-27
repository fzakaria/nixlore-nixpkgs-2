From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Tue, 27 Oct 2020 17:52:53 +0000
Message-ID: <101533.rc512906687@nixpkgs.nixlore.dev>
In-Reply-To: <101533.rc512852192@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev> <101533.rc512852192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#discussion_r512906687
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -3145,6 +3145,8 @@ in
>  
>    dev86 = callPackage ../development/compilers/dev86 { };
>  
> +  diagrams = with python3.pkgs; toPythonApplication diagrams;

This makes it so you can install `diagrams` and have the executable, as well as use `python3Packages.diagrams` if you want to import the library.

Read up on it here https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#topythonapplication-function.
