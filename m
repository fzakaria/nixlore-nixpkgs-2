From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:02:59 +0000
Message-ID: <207605.rc1058562175@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.0dcce69be6bc@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.0dcce69be6bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058562175
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
> @@ -1,16 +1,28 @@
> [...]
> +  pname = "apcu";
>  
> -  version = "1.11.0beta";
> -  sha256 = "sha256-HbVLN6fg2htYZgAFw+IhYHP+XN8j7cTLG6S0YHHOC14=";
> +  src = fetchFromGitHub {
> +    owner = "php-amqp";
> +    repo = "php-amqp";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
