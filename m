From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.asf_search: init at 3.0.6
Date: Mon, 31 Jan 2022 15:04:31 +0000
Message-ID: <157504.rc795757610@nixpkgs.nixlore.dev>
In-Reply-To: <157504.patch.6ec688ebc100@nixpkgs.nixlore.dev>
References: <157504@nixpkgs.nixlore.dev> <157504.patch.6ec688ebc100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157504#discussion_r795757610
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -628,6 +628,8 @@ in {
>  
>    ase = callPackage ../development/python-modules/ase { };
>  
> +  asf_search = callPackage ../development/python-modules/asf_search { };

```suggestion
  asf-search = callPackage ../development/python-modules/asf-search { };
```
Please normalize the attribute name. According to the [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names)
