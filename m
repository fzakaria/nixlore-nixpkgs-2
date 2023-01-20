From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.fastparquet: 0.8.1 -> 2022.12.0 and python3Packages.dask: 2022.10.2 -> 2023.1.0
Date: Fri, 20 Jan 2023 12:34:40 +0000
Message-ID: <211599.rc1082464692@nixpkgs.nixlore.dev>
In-Reply-To: <211599.patch.fa5ac8221362@nixpkgs.nixlore.dev>
References: <211599@nixpkgs.nixlore.dev> <211599.patch.fa5ac8221362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211599#discussion_r1082464692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask/default.nix b/pkgs/development/python-modules/dask/default.nix
> @@ -36,17 +36,9 @@ buildPythonPackage rec {
> [...]
>      repo = pname;
>      rev = version;
> -    hash = "sha256-zHJR2WjHigUMWtRJW25+gk1fKGKedU53BBjwx5zaodA=";
> +    hash = "sha256-avyrKBAPyYZBNgItnkNCferqb6+4yeGpBAZhSkL/fFA=";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
