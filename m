From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnix-hashes: fix tests, add me as maintainer
Date: Sat, 17 Apr 2021 21:40:58 +0000
Message-ID: <119749.rc615307529@nixpkgs.nixlore.dev>
In-Reply-To: <119749.patch.2174552e6022@nixpkgs.nixlore.dev>
References: <119749@nixpkgs.nixlore.dev> <119749.patch.2174552e6022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119749#discussion_r615307529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/rnix-hashes/default.nix b/pkgs/tools/nix/rnix-hashes/default.nix
> @@ -10,12 +11,19 @@ rustPlatform.buildRustPackage rec {
>      sha256 = "SzHyG5cEjaaPjTkn8puht6snjHMl8DtorOGDjxakJfA=";
>    };
>  
> +  patches = [
> +    (fetchpatch {

```suggestion
    # fix test failure
    (fetchpatch {
```
