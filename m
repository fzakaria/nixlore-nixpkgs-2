From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 04:35:53 +0000
Message-ID: <102675.rc517092778@nixpkgs.nixlore.dev>
In-Reply-To: <102675.patch.4a59bd1444d6@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.patch.4a59bd1444d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517092778
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -1347,6 +1349,8 @@ in {
>  
>    cppy = callPackage ../development/python-modules/cppy { };
>  
> +  cPyparsing = callPackage ../development/python-modules/cPyparsing { };

```suggestion
  cpyparsing = callPackage ../development/python-modules/cpyparsing { };
```
Please normalize the attribute name. According to the [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names)
