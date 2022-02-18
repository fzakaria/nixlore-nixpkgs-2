From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.aesara: init at 2.4.0
Date: Fri, 18 Feb 2022 13:20:24 +0000
Message-ID: <160155.rc809991957@nixpkgs.nixlore.dev>
In-Reply-To: <160155.rc807854626@nixpkgs.nixlore.dev>
References: <160155@nixpkgs.nixlore.dev> <160155.rc807854626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160155#discussion_r809991957
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5054,6 +5062,8 @@ in {
>  
>    minidump = callPackage ../development/python-modules/minidump { };
>  
> +  miniKanren = callPackage ../development/python-modules/miniKanren { };

https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines

> Attribute names in python-packages.nix as well as pnames should match the library's name on PyPI, but be normalized according to [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names). This means that characters should be converted to lowercase and . and _ should be replaced by a single - (foo-bar-baz instead of Foo__Bar.baz). If necessary, pname has to be given a different value within fetchPypi.
