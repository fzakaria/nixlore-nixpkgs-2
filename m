From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.black: 20.8b1 -> 21.4b2
Date: Mon, 31 May 2021 12:51:56 +0000
Message-ID: <120684.rc642466189@nixpkgs.nixlore.dev>
In-Reply-To: <120684.patch.6f6270d477a3@nixpkgs.nixlore.dev>
References: <120684@nixpkgs.nixlore.dev> <120684.patch.6f6270d477a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120684#discussion_r642466189
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyls-black/default.nix b/pkgs/development/python-modules/pyls-black/default.nix
> @@ -13,6 +13,15 @@ buildPythonPackage rec {
> [...]
>    };
>  
> +  # Fix test failure with black 21.4b0+
> +  # Remove if https://github.com/rupert/pyls-black/pull/39 merged.
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/rupert/pyls-black/commit/728207b540d9c25eb0d1cd96419ebfda2e257f63.patch";
> +      sha256 = "044zpkwjfjnslhl2jq0fn74fw2r556gmwsjdq88mbb0jph9lm3xs";

```suggestion
      sha256 = "0i3w5myhjl5lq1lpkizagnmk6m8fkn3igfyv5f2qcrn5n7f119ak";
```
