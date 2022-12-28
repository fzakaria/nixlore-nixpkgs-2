From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:07:12 +0000
Message-ID: <207605.rc1058563740@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.5e4eb3caa164@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.5e4eb3caa164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058563740
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/pcov/default.nix b/pkgs/development/php-packages/pcov/default.nix
> @@ -1,13 +1,24 @@
> [...]
>    pname = "pcov";
>  
> -  version = "1.0.11";
> -  sha256 = "sha256-rSLmTNOvBlMwGCrBQsHDq0Dek0SCzUAPi9dgZBMKwkI=";
> +  src = fetchFromGitHub {
> +    owner = "krakjoe";
> +    repo = "pcov";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
