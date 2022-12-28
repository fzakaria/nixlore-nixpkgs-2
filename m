From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:06:47 +0000
Message-ID: <207605.rc1058563582@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.9501edfefb53@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.9501edfefb53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058563582
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/openswoole/default.nix b/pkgs/development/php-packages/openswoole/default.nix
> @@ -1,17 +1,26 @@
> [...]
>  
> +  passthru = {
> +    updateScript = nix-update-script {};
> +  };
> +
>    meta = with lib; {
> -    changelog = "https://pecl.php.net/package/openswoole/${version}";
> +    changelog = "https://github.com/openswoole/swoole-src/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/openswoole/swoole-src/releases/tag/v${version}";
```
