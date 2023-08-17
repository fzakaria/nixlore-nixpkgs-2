From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.datetime: 5.1 -> 5.2
Date: Thu, 17 Aug 2023 00:44:02 +0000
Message-ID: <249633.rc1296563435@nixpkgs.nixlore.dev>
In-Reply-To: <249633.patch.29eb909fe2f1@nixpkgs.nixlore.dev>
References: <249633@nixpkgs.nixlore.dev> <249633.patch.29eb909fe2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249633#discussion_r1296563435
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datetime/default.nix b/pkgs/development/python-modules/datetime/default.nix
> @@ -32,7 +32,7 @@ buildPythonPackage rec {
>    meta = with lib; {
>      description = "DateTime data type, as known from Zope";
>      homepage = "https://github.com/zopefoundation/DateTime";
> -    changelog = "https://github.com/zopefoundation/DateTime/releases/tag/${version}";
> +    changelog = "https://github.com/zopefoundation/DateTime/blob${version}/CHANGES.rst";

```suggestion
    changelog = "https://github.com/zopefoundation/DateTime/blob/${version}/CHANGES.rst";
```
