From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.autofaiss: 2.15.3 -> 2.15.4
Date: Mon, 26 Dec 2022 04:35:50 +0000
Message-ID: <207686.rc1057058165@nixpkgs.nixlore.dev>
In-Reply-To: <207686.rc1056987047@nixpkgs.nixlore.dev>
References: <207686@nixpkgs.nixlore.dev> <207686.rc1056987047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207686#discussion_r1057058165
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/autofaiss/default.nix b/pkgs/development/python-modules/autofaiss/default.nix
> @@ -38,9 +44,18 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [ embedding-reader fsspec numpy faiss fire pyarrow ];
> +  propagatedBuildInputs = [
> +    embedding-reader
> +    fsspec
> +    numpy
> +    faiss
> +    fire

resolved in https://github.com/NixOS/nixpkgs/pull/207686/commits/5c39d7268ca4b706c97ee23b6ff0d15b0d0176e7
