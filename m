From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kigo: fix meta
Date: Fri, 28 Aug 2020 08:30:29 +0000
Message-ID: <96527.rc478941424@nixpkgs.nixlore.dev>
In-Reply-To: <96527.patch.d7943ce2d83d@nixpkgs.nixlore.dev>
References: <96527@nixpkgs.nixlore.dev> <96527.patch.d7943ce2d83d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96527#discussion_r478941424
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kigo.nix b/pkgs/applications/kde/kigo.nix
> @@ -3,8 +3,8 @@
>  mkDerivation {
>    name = "kigo";
>    meta = with lib; {
> -    homepage = "https://kde.org/applications/en/games/org/kde.kigo";
> -    description = "Kigo est une implémentation libre du jeu de Go";
> +    homepage = "https://kde.org/applications/en/games/org.kde.kigo";
> +    description = "Kigo is an open-source implementation of the popular Go game";

```suggestion
    description = "An open-source implementation of the popular Go game";
```

Following CONTRIBUTING.md, *`meta.description` should: Not start with the package name.*
