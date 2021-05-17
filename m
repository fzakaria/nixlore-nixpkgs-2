From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.spacy_models: 2.3.0 -> 3.0.0
Date: Mon, 17 May 2021 07:53:47 +0000
Message-ID: <123208.rc633301840@nixpkgs.nixlore.dev>
In-Reply-To: <123208.rc633140608@nixpkgs.nixlore.dev>
References: <123208@nixpkgs.nixlore.dev> <123208.rc633140608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123208#discussion_r633301840
X-GitHub-Login: danieldk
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

Thanks! Fixed. I also changed the license to `mit`. In contrast to upstream `pkuseg`, `spacy-pkuseg` has redistributable data:

https://github.com/explosion/spaCy/issues/6214#issuecomment-704739719
