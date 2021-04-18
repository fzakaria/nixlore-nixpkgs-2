From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nginxQuic package and boringssl update
Date: Sun, 18 Apr 2021 17:06:03 +0000
Message-ID: <119813.rc615426675@nixpkgs.nixlore.dev>
In-Reply-To: <119813.patch.11838150a711@nixpkgs.nixlore.dev>
References: <119813@nixpkgs.nixlore.dev> <119813.patch.11838150a711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119813#discussion_r615426675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boringssl/default.nix b/pkgs/development/libraries/boringssl/default.nix
> @@ -1,22 +1,38 @@
> [...]
> +, ninja
> +, perl
> +, buildGoModule
> +}:
>  
>  # reference: https://boringssl.googlesource.com/boringssl/+/2661/BUILDING.md
> -stdenv.mkDerivation {
> +# stdenv.mkDerivation {

```suggestion
```
