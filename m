From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:06:38 +0000
Message-ID: <207605.rc1058563511@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.9501edfefb53@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.9501edfefb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058563511
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
> @@ -1,17 +1,26 @@
> [...]
> +  inherit version;
> +  pname = "openswoole";
>  
> -  sha256 = "16fxwkjqihinzsmjbpzslf13m8yp0wnsqa2y5g0b07cf15g6qbny";
> +  src = fetchFromGitHub {
> +    owner = "openswoole";
> +    repo = "swoole-src";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
