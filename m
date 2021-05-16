From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spacy_models: 2.3.0 -> 3.0.0
Date: Sun, 16 May 2021 21:17:59 +0000
Message-ID: <123208.rc633140608@nixpkgs.nixlore.dev>
In-Reply-To: <123208.patch.f7d1c6593b6e@nixpkgs.nixlore.dev>
References: <123208@nixpkgs.nixlore.dev> <123208.patch.f7d1c6593b6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123208#discussion_r633140608
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7686,10 +7692,16 @@ in {
> [...]
>  
> +  spacy-alignments = callPackage ../development/python-modules/spacy-alignments { };
> +
>    spacy-legacy = callPackage ../development/python-modules/spacy/legacy.nix { };
>  
>    spacy_models = callPackage ../development/python-modules/spacy/models.nix { };
>  
> +  spacy_pkuseg = callPackage ../development/python-modules/spacy_pkuseg { };

Please normalize the attribute name. According to the [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names)
