From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] geckodriver: update to 0.31.0
Date: Fri, 07 Oct 2022 01:09:33 +0000
Message-ID: <194839.rc989590665@nixpkgs.nixlore.dev>
In-Reply-To: <194839.patch.b72525e1932b@nixpkgs.nixlore.dev>
References: <194839@nixpkgs.nixlore.dev> <194839.patch.b72525e1932b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194839#discussion_r989590665
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/geckodriver/default.nix b/pkgs/development/tools/geckodriver/default.nix
> @@ -1,28 +1,23 @@
> [...]
> +, fetchFromGitHub
>  , rustPlatform
>  , stdenv
>  , Security
>  , libiconv
>  }:
>  
>  rustPlatform.buildRustPackage {

```suggestion
rustPlatform.buildRustPackage rec {
```
