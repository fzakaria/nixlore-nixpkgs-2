From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emscripten: 3.1.41 -> 3.1.42
Date: Wed, 28 Jun 2023 15:09:45 +0000
Message-ID: <240227.rc1245380727@nixpkgs.nixlore.dev>
In-Reply-To: <240227.patch.9d2864289e65@nixpkgs.nixlore.dev>
References: <240227@nixpkgs.nixlore.dev> <240227.patch.9d2864289e65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240227#discussion_r1245380727
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/default.nix b/pkgs/development/compilers/emscripten/default.nix
> @@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "emscripten-core";
>      repo = "emscripten";
> -    sha256 = "sha256-yQZrAQfNZZd65a14AFObrLrBzePBDnK0J87oTEB1Dcw=";
> +    sha256 = "sha256-elp/LPd9SAuVZy42Wkgb6pCbPi2GnETTfyRJqU92S0E=";

```suggestion
    hash = "sha256-elp/LPd9SAuVZy42Wkgb6pCbPi2GnETTfyRJqU92S0E=";
```
