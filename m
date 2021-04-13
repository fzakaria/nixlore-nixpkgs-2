From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megapixels: 0.15.0 -> 0.16.0
Date: Tue, 13 Apr 2021 10:33:01 +0000
Message-ID: <119313.rc612327484@nixpkgs.nixlore.dev>
In-Reply-To: <119313.patch.bc3419d171a4@nixpkgs.nixlore.dev>
References: <119313@nixpkgs.nixlore.dev> <119313.patch.bc3419d171a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119313#discussion_r612327484
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/megapixels/default.nix b/pkgs/applications/graphics/megapixels/default.nix
> @@ -26,12 +26,12 @@ let
>  in
>  stdenv.mkDerivation rec {
>    pname = "megapixels";
> -  version = "0.15.0";
> +  version = "0.16.0";
>  
>    src = fetchgit {

```suggestion
  src = fetchFromSourcehut {
```
