From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arpack: 3.7.0 -> 3.8.0
Date: Fri, 26 Mar 2021 12:31:38 +0000
Message-ID: <117685.rc602243936@nixpkgs.nixlore.dev>
In-Reply-To: <117685.patch.9e4b635dee8b@nixpkgs.nixlore.dev>
References: <117685@nixpkgs.nixlore.dev> <117685.patch.9e4b635dee8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117685#discussion_r602243936
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/arpack/default.nix b/pkgs/development/libraries/science/math/arpack/default.nix
> @@ -1,17 +1,25 @@
> [...]
>      repo = "arpack-ng";
>      rev = version;
> -    sha256 = "1x7a1dj3dg43nlpvjlh8jzzbadjyr3mbias6f0256qkmgdyk4izr";
> +    sha256 = "sha256-nc710iLRqy/p3EaVgbEoCRzNJ9GpKqqQp33tbn7R6lA=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # https://github.com/opencollab/arpack-ng/pull/301
    (fetchpatch {
```
