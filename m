From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pysolfc: 2.6.4 -> 2.16.0
Date: Wed, 28 Sep 2022 09:20:08 +0000
Message-ID: <193284.rc982161627@nixpkgs.nixlore.dev>
In-Reply-To: <193284.patch.05242b2ccca0@nixpkgs.nixlore.dev>
References: <193284@nixpkgs.nixlore.dev> <193284.patch.05242b2ccca0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193284#discussion_r982161627
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8542,6 +8544,8 @@ in {
>  
>    pysocks = callPackage ../development/python-modules/pysocks { };
>  
> +  pysol_cards = callPackage ../development/python-modules/pysol_cards { };

```suggestion
  pysol-cards = callPackage ../development/python-modules/pysol-cards { };
```
