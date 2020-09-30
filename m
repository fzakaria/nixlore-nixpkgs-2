From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.CppHeaderParser: init at 2.7.4
Date: Wed, 30 Sep 2020 23:36:21 +0000
Message-ID: <99206.rc497857981@nixpkgs.nixlore.dev>
In-Reply-To: <99206.patch.0330e803afb1@nixpkgs.nixlore.dev>
References: <99206@nixpkgs.nixlore.dev> <99206.patch.0330e803afb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99206#discussion_r497857981
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1321,6 +1321,8 @@ in {
>  
>    cozy = callPackage ../development/python-modules/cozy { };
>  
> +  CppHeaderParser = callPackage ../development/python-modules/CppHeaderParser { };

Please normalize the attribute name. According to the [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names)

```suggestion
  cppheaderparser = callPackage ../development/python-modules/CppHeaderParser { };
```
