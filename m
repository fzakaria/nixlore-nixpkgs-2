From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] tandoor-recipes: init at 1.4.1
Date: Fri, 23 Sep 2022 12:43:40 +0000
Message-ID: <191532.rc978596795@nixpkgs.nixlore.dev>
In-Reply-To: <191532.patch.81ab6b593ba7@nixpkgs.nixlore.dev>
References: <191532@nixpkgs.nixlore.dev> <191532.patch.81ab6b593ba7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191532#discussion_r978596795
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5036,6 +5058,8 @@ in {
>  
>    lark = callPackage ../development/python-modules/lark { };
>  
> +  language-tags = callPackage ../development/python-modules/language-tags { };
> +

Wrong order

```suggestion
  language-tags = callPackage ../development/python-modules/language-tags { };

  lark = callPackage ../development/python-modules/lark { };
```
