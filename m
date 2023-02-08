From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.deep-translator: 1.9.2 -> 1.9.3
Date: Wed, 08 Feb 2023 14:18:07 +0000
Message-ID: <214419.rc1100201833@nixpkgs.nixlore.dev>
In-Reply-To: <214419.patch.0e52a5627ecf@nixpkgs.nixlore.dev>
References: <214419@nixpkgs.nixlore.dev> <214419.patch.0e52a5627ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214419#discussion_r1100201833
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deep-translator/default.nix b/pkgs/development/python-modules/deep-translator/default.nix
> @@ -25,8 +35,9 @@ buildPythonPackage rec {
>    doCheck = false;
>  
>    meta = with lib; {
> -    description = "Flexible, free and unlimited Python tool to translate between different languages in a simple way using multiple translators";
> +    description = "Python tool to translate between different languages by using multiple translators";
>      homepage = "https://deep-translator.readthedocs.io";
> +    changelog = "https://github.com/nidhaloff/deep-translator/releases/tag/v1.10.0";
>      license = licenses.mit;

```suggestion
    license = licenses.asl20;
```
