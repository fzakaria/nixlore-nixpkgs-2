From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.ffcv: 0.0.3 -> 1.0.0
Date: Sat, 23 Sep 2023 21:35:14 +0000
Message-ID: <256875.rc1335070073@nixpkgs.nixlore.dev>
In-Reply-To: <256875.patch.4db135ddc349@nixpkgs.nixlore.dev>
References: <256875@nixpkgs.nixlore.dev> <256875.patch.4db135ddc349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256875#discussion_r1335070073
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ffcv/default.nix b/pkgs/development/python-modules/ffcv/default.nix
> @@ -13,14 +13,13 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "libffcv";
>      repo = pname;
> -    # See https://github.com/libffcv/ffcv/issues/158.
> -    rev = "131d56235eca3f1497bb84eeaec82c3434ef25d8";
> -    sha256 = "0f7q2x48lknnf98mqaa35my05qwvdgv0h8l9lpagdw6yhx0a6p2x";
> +    rev = "refs/tags/v${version}";
> +    sha256 = "sha256-L2mwGFivq/gtAw+1D6U2jbW6VxYgetHX7OUrjwyybqE=";

```suggestion
    hash = "sha256-L2mwGFivq/gtAw+1D6U2jbW6VxYgetHX7OUrjwyybqE=";
```
