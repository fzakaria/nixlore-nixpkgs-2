From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labelImg: 1.8.3 -> 1.8.6
Date: Tue, 26 Dec 2023 15:51:55 +0000
Message-ID: <228562.rc1436515629@nixpkgs.nixlore.dev>
In-Reply-To: <228562.patch.c4604c0bc00d@nixpkgs.nixlore.dev>
References: <228562@nixpkgs.nixlore.dev> <228562.patch.c4604c0bc00d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228562#discussion_r1436515629
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/machine-learning/labelimg/default.nix b/pkgs/applications/science/machine-learning/labelimg/default.nix
> @@ -1,21 +1,33 @@
> [...]
> -    version = "1.8.3";
> +    version = "1.8.6";
>      src = fetchFromGitHub {
>        owner = "tzutalin";
>        repo = "labelImg";
>        rev = "v${version}";
> -      sha256 = "07v106fzlmxrbag4xm06m4mx9m0gckb27vpwsn7sap1bbgc1pap5";
> +      sha256 = "sha256-RJxCtiDOePajlrjy9cpKETSKsWlH/Dlu1iFMj2aO4XU=";

```suggestion
      hash = "sha256-RJxCtiDOePajlrjy9cpKETSKsWlH/Dlu1iFMj2aO4XU=";
```
