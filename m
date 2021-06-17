From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotlin: add maintainer SubhrajyotiSen
Date: Thu, 17 Jun 2021 11:28:04 +0000
Message-ID: <127198.rc653475596@nixpkgs.nixlore.dev>
In-Reply-To: <127198.patch.157e88f8d8c8@nixpkgs.nixlore.dev>
References: <127198@nixpkgs.nixlore.dev> <127198.patch.157e88f8d8c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127198#discussion_r653475596
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
> @@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
>      homepage = "https://kotlinlang.org/";
>      license = lib.licenses.asl20;
>      maintainers = with lib.maintainers;

```suggestion
    maintainers = with lib.maintainers; [ SubhrajyotiSen ];
```
