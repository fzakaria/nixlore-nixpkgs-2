From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lightgbm: init at 2023-02-18
Date: Sun, 23 Apr 2023 23:43:25 +0000
Message-ID: <216971.rc1174672590@nixpkgs.nixlore.dev>
In-Reply-To: <216971.patch.5b4f752f9f4b@nixpkgs.nixlore.dev>
References: <216971@nixpkgs.nixlore.dev> <216971.patch.5b4f752f9f4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216971#discussion_r1174672590
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lightgbm/default.nix b/pkgs/development/libraries/lightgbm/default.nix
> @@ -0,0 +1,142 @@
> [...]
> +      cp -r com $out
> +      cp -r lightgbmlib.jar $out
> +    '' + ''
> +    '' + lib.optionalString javaWrapper ''
> +      cp -r java $out
> +      cp -r com $out
> +      cp -r lightgbmlib.jar $out
> +    '' + lib.optionals rLibrary ''

```suggestion
    '' + lib.optionalString rLibrary ''
```
