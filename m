From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pandas: fix scipy coo_matrix test
Date: Sun, 28 Feb 2021 10:27:16 +0000
Message-ID: <114590.rc584273412@nixpkgs.nixlore.dev>
In-Reply-To: <114590.patch.ff16227351e6@nixpkgs.nixlore.dev>
References: <114590@nixpkgs.nixlore.dev> <114590.patch.ff16227351e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114590#discussion_r584273412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas/default.nix b/pkgs/development/python-modules/pandas/default.nix
> @@ -34,6 +34,9 @@ buildPythonPackage rec {
>      inherit pname version;
>      sha256 = "06vhk75hmzgv1sfbjzgnsw9x10h7y6bd6s6z7d6lfnn7wcgc83zi";
>    };
> +

```suggestion

```
