From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rime-array: 2016-09-01 -> 2021-08-24
Date: Thu, 30 Sep 2021 15:23:02 +0000
Message-ID: <140008.rc719517623@nixpkgs.nixlore.dev>
In-Reply-To: <140008.patch.0fdcbce23dad@nixpkgs.nixlore.dev>
References: <140008@nixpkgs.nixlore.dev> <140008.patch.0fdcbce23dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140008#discussion_r719517623
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/brise/fetchPackages.nix b/pkgs/data/misc/brise/fetchPackages.nix
> @@ -4,8 +4,8 @@ fetchFromGitHub:
>  ln -sv ${fetchFromGitHub {
>    owner = "rime";
>    repo = "rime-array";
> -  rev = "9ca2b725ae52c9b3185213e3555df1f9d4f1c53f";
> -  sha256 = "0x3sifdpdivr8ssynjhc4g1zfl6h9hm9nh9p9zb9wkh1ky9z7kha";
> +  rev = "d10f2f8b2aec7c7e736ace01e8a399e5ae5e7c3a";
> +  hash = "sha256-4t6+gh2V57SueDp9Tn6vTuxQCZNGzjLdJEhzIEqRjdI=";

```suggestion
  sha256 = "sha256-4t6+gh2V57SueDp9Tn6vTuxQCZNGzjLdJEhzIEqRjdI=";
```
