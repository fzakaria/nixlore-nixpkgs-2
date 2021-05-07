From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.spacy: Add dependencies for 3.0.5
Date: Fri, 07 May 2021 22:22:21 +0000
Message-ID: <122112.rc628574591@nixpkgs.nixlore.dev>
In-Reply-To: <122112.patch.73c3c6ac1988@nixpkgs.nixlore.dev>
References: <122112@nixpkgs.nixlore.dev> <122112.patch.73c3c6ac1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122112#discussion_r628574591
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7611,6 +7613,8 @@ in {
>  
>    spacy = callPackage ../development/python-modules/spacy { };
>  
> +  spacy_legacy = callPackage ../development/python-modules/spacy/legacy.nix { };

Please normalize the attribute name. According to the [python contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines), package names within nix should follow [PEP 0503](https://www.python.org/dev/peps/pep-0503/#normalized-names)

`spacy-legacy`
