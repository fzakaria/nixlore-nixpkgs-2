From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightd: 5.7 -> 5.8
Date: Sat, 01 Jul 2023 20:46:40 +0000
Message-ID: <240816.rc1248972267@nixpkgs.nixlore.dev>
In-Reply-To: <240816.patch.75087f0e794e@nixpkgs.nixlore.dev>
References: <240816@nixpkgs.nixlore.dev> <240816.patch.75087f0e794e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240816#discussion_r1248972267
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/clight/clightd.nix b/pkgs/applications/misc/clight/clightd.nix
> @@ -10,13 +10,13 @@
> [...]
> +  version = "5.8";
>  
>    src = fetchFromGitHub {
>      owner = "FedeDP";
>      repo = "Clightd";
>      rev = version;
> -    sha256 = "sha256-4daM6Z67d52v2LmzqSZ6RSAHznyZNEqvAdWCuVFi0Kw=";
> +    sha256 = "sha256-Lmno/TJVCQVNzfpKNZzuDf2OM6w6rbz+zJTr3zVo/CM=";

```suggestion
    hash = "sha256-Lmno/TJVCQVNzfpKNZzuDf2OM6w6rbz+zJTr3zVo/CM=";
```
