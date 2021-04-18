From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/labeler.yml: add bsd label
Date: Sun, 18 Apr 2021 20:37:34 +0000
Message-ID: <119828.rc615450893@nixpkgs.nixlore.dev>
In-Reply-To: <119828.patch.c6fae5690ac6@nixpkgs.nixlore.dev>
References: <119828@nixpkgs.nixlore.dev> <119828.patch.c6fae5690ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119828#discussion_r615450893
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/labeler.yml b/.github/labeler.yml
> @@ -5,6 +5,10 @@
>    - pkgs/development/libraries/agda/**/*
>    - pkgs/top-level/agda-packages.nix
>  
> +"6.topic: bsd":
> +  - pkgs/os-specific/bsd
> +  - pkgs/stdenv/freebsd

```suggestion
  - pkgs/os-specific/bsd/**/*
  - pkgs/stdenv/freebsd/**/*
```
