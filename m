From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Remove some dead packages
Date: Sun, 06 Feb 2022 23:12:13 +0000
Message-ID: <158412.rc800246690@nixpkgs.nixlore.dev>
In-Reply-To: <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
References: <158412@nixpkgs.nixlore.dev> <158412.patch.0ca215ac9549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158412#discussion_r800246690
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -251,6 +253,7 @@ mapAliases ({
>    emacsWithPackages = emacs.pkgs.withPackages; # added 2020-12-18
>    emacsPackages = emacs.pkgs; # added 2020-12-18
>    enblendenfuse = enblend-enfuse; # 2015-09-30
> +  encryptr = throw "encryptr was removed because it reached end of life"; # added 2022-02-06

```suggestion
  encryptr = throw "encryptr has been removed because it reached end of life"; # added 2022-02-06
```
