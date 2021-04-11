From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go_2-dev: 2020-12-08 -> 2021-03-22
Date: Sun, 11 Apr 2021 14:13:38 +0000
Message-ID: <119088.rc611194920@nixpkgs.nixlore.dev>
In-Reply-To: <119088.patch.4eebd55bf28e@nixpkgs.nixlore.dev>
References: <119088@nixpkgs.nixlore.dev> <119088.patch.4eebd55bf28e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119088#discussion_r611194920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/2-dev.nix b/pkgs/development/compilers/go/2-dev.nix
> @@ -39,12 +39,12 @@ in
> [...]
> +  version = "2021-03-22";
>  
>    src = fetchgit {
>      url = https://go.googlesource.com/go;
> -    rev = "abe4d3dce12252ed09216eaa67b7dab8c8922537";
> -    sha256 = "sha256:1d46w8426148q81fvrifx9glgn402jvf29n44i8j8g1pvzkfckh6";
> +    rev = "a4b4db4cdeefb7b4ea5adb09073dd123846b3588";
> +    sha256 = "sha256:1wqqnywcrfazydi5wcg04s6zgsfh4m879vxfgacgrnigd23ynhvr";

```suggestion
    sha256 = "1wqqnywcrfazydi5wcg04s6zgsfh4m879vxfgacgrnigd23ynhvr";
```
