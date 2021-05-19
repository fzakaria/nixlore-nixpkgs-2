From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add output `wheel`
Date: Wed, 19 May 2021 09:24:42 +0000
Message-ID: <122573.rc635066111@nixpkgs.nixlore.dev>
In-Reply-To: <122573.patch.2637bbac6063@nixpkgs.nixlore.dev>
References: <122573@nixpkgs.nixlore.dev> <122573.patch.2637bbac6063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122573#discussion_r635066111
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -87,6 +88,10 @@
>  # "other" : Provide your own buildPhase and installPhase.
>  , format ? "setuptools"
>  
> +# wether to keep .whl files
> +# If enbabled the .whl files will be put in a separate output `wheel`

whether
enabled
