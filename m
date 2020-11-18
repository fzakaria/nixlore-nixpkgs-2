From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.feedparser: 5.2.1 -> 6.0.1
Date: Wed, 18 Nov 2020 06:27:42 +0000
Message-ID: <101635.rc525841723@nixpkgs.nixlore.dev>
In-Reply-To: <101635.patch.084bee515809@nixpkgs.nixlore.dev>
References: <101635@nixpkgs.nixlore.dev> <101635.patch.084bee515809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101635#discussion_r525841723
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2032,6 +2032,7 @@ in {
>    feedgenerator = callPackage ../development/python-modules/feedgenerator { inherit (pkgs) glibcLocales; };
>  
>    feedparser = callPackage ../development/python-modules/feedparser { };
> +  feedparser5 = callPackage ../development/python-modules/feedparser/5.x.nix { };  # For Python 2.x compatibility.

```suggestion
  feedparser_5 = callPackage ../development/python-modules/feedparser/5.x.nix { };  # For Python 2.x compatibility.
```
