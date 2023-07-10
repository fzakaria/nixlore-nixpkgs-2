From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.mongodb: 1.15.0 -> 1.16.1
Date: Mon, 10 Jul 2023 11:07:08 +0000
Message-ID: <242366.rc1258087086@nixpkgs.nixlore.dev>
In-Reply-To: <242366.patch.5416f26eee04@nixpkgs.nixlore.dev>
References: <242366@nixpkgs.nixlore.dev> <242366.patch.5416f26eee04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242366#discussion_r1258087086
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/mongodb/default.nix b/pkgs/development/php-packages/mongodb/default.nix
> @@ -1,21 +1,31 @@
> [...]
>  , icu64
>  , openssl
>  , snappy
>  , zlib
> -, darwin
> -}:
> +, Security
> +, CommonCrypto

```suggestion
, Libsystem
```
