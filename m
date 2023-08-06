From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sun, 06 Aug 2023 13:36:15 +0000
Message-ID: <203093.rc1285220128@nixpkgs.nixlore.dev>
In-Reply-To: <203093.rc1269177463@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev> <203093.rc1269177463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#discussion_r1285220128
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8036,6 +8036,8 @@ self: super: with self; {
>  
>    pylatexenc = callPackage ../development/python-modules/pylatexenc { };
>  
> +  pylatex = callPackage ../development/python-modules/pylatex { };

You're right!
I rebased with the master branch and made sure the packages are ordered correctly!
