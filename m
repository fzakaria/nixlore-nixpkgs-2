From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ETH2 Validator node support
Date: Sat, 02 Jan 2021 17:58:15 +0000
Message-ID: <106063.rc550905129@nixpkgs.nixlore.dev>
In-Reply-To: <106063@nixpkgs.nixlore.dev>
References: <106063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106063#discussion_r550905129
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/openethereum/default.nix b/pkgs/applications/blockchains/openethereum/default.nix
> @@ -18,10 +19,17 @@ rustPlatform.buildRustPackage rec {
> [...]
> -    sha256 = "cs84Zz0nhagGDu5sDFTaFZF3SPEgJU8F4vGX7KLihOM=";
> +    sha256 = "1qw4waifr5ziw82ly990y547g48mv9a0qv7f1q3ai1977mkkikvj";
>    };
>  
> -  cargoSha256 = "6suNkHw1BbISb0MkYkUaD+mpUal+kn3y1SFVqzJFqJc=";
> +  cargoPatches = [
> +    (fetchpatch {
> +      url = "https://github.com/openethereum/openethereum/commit/233bab2ee7c760327abbab85e5f82affea1a9f99.patch";

Please comment what this patch fixes.
