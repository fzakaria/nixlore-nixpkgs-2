From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rime-array: 2016-09-01 -> 2021-08-24
Date: Thu, 30 Sep 2021 15:23:10 +0000
Message-ID: <140008.rc719517740@nixpkgs.nixlore.dev>
In-Reply-To: <140008.patch.0fdcbce23dad@nixpkgs.nixlore.dev>
References: <140008@nixpkgs.nixlore.dev> <140008.patch.0fdcbce23dad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140008#discussion_r719517740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/rime-data/fetchSchema.nix b/pkgs/data/misc/rime-data/fetchSchema.nix
> @@ -5,8 +5,8 @@ mkdir -p package/rime
>  ln -sv ${fetchFromGitHub {
>    owner = "rime";
>    repo = "rime-array";
> -  rev = "8514193da939bc8888ad6a744f5e5921d4baebc7";
> -  sha256 = "1fy7pcq7d8m0wzkkhklmv6p370ms9lqc1zpndyy2xjamzrbb9l83";
> +  rev = "d10f2f8b2aec7c7e736ace01e8a399e5ae5e7c3a";
> +  hash = "sha256-4t6+gh2V57SueDp9Tn6vTuxQCZNGzjLdJEhzIEqRjdI=";

```suggestion
  sha256 = "sha256-4t6+gh2V57SueDp9Tn6vTuxQCZNGzjLdJEhzIEqRjdI=";
```
