From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:03:45 +0000
Message-ID: <207605.rc1058562486@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.51e1f61039fb@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.51e1f61039fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058562486
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/apcu/default.nix b/pkgs/development/php-packages/apcu/default.nix
> @@ -1,10 +1,17 @@
> [...]
>    pname = "apcu";
>  
> -  version = "5.1.22";
> -  sha256 = "sha256-AQoNj9ES4e16UqNWGR2jaWprdjGUI/ew396u6vy0Gh4=";
> +  src = fetchFromGitHub {
> +    owner = "krakjoe";
> +    repo = "apcu";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
