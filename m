From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goku: 0.5.2 -> 0.6.0, fix deps, add aarch64
Date: Wed, 21 Dec 2022 19:37:09 +0000
Message-ID: <205182.rc1054777055@nixpkgs.nixlore.dev>
In-Reply-To: <205182.patch.d8b19108efad@nixpkgs.nixlore.dev>
References: <205182@nixpkgs.nixlore.dev> <205182.patch.d8b19108efad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205182#discussion_r1054777055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/goku/default.nix b/pkgs/os-specific/darwin/goku/default.nix
> @@ -1,23 +1,33 @@
> [...]
> +    };
>  
>    nativeBuildInputs = [
>      unzip
>    ];
>  
> -  sourceRoot = ".";
> +  buildInputs = with pkgs; [

```suggestion
  buildInputs = [
```
