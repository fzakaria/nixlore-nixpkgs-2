From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] PHP: Bump versions
Date: Wed, 28 Dec 2022 20:01:08 +0000
Message-ID: <207605.rc1058561606@nixpkgs.nixlore.dev>
In-Reply-To: <207605.patch.4557de030973@nixpkgs.nixlore.dev>
References: <207605@nixpkgs.nixlore.dev> <207605.patch.4557de030973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207605#discussion_r1058561606
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/ast/default.nix b/pkgs/development/php-packages/ast/default.nix
> @@ -1,12 +1,24 @@
> [...]
> +  };
> +
> +  passthru = {
> +    updateScript = nix-update-script {};
> +  };
>  
>    meta = with lib; {
> +    changelog = "https://github.com/nikic/php-ast/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/nikic/php-ast/releases/tag/v${version}";
```
