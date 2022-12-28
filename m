From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:03:08 +0000
Message-ID: <207605.rc1058562219@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.0dcce69be6bc@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.0dcce69be6bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058562219
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/amqp/default.nix b/pkgs/development/php-packages/amqp/default.nix
> @@ -1,16 +1,28 @@
> [...]
>    AMQP_DIR = rabbitmq-c;
>  
> +  passthru = {
> +    updateScript = nix-update-script {};
> +  };
> +
>    meta = with lib; {
> +    changelog = "https://github.com/php-amqp/php-amqp/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/php-amqp/php-amqp/releases/tag/v${version}";
```
