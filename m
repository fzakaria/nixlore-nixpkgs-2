From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: actually fix split BTFs
Date: Tue, 02 Aug 2022 13:21:11 +0000
Message-ID: <184812.rc935588066@nixpkgs.nixlore.dev>
In-Reply-To: <184812.patch.6cd9a388df90@nixpkgs.nixlore.dev>
References: <184812@nixpkgs.nixlore.dev> <184812.patch.6cd9a388df90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184812#discussion_r935588066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
> @@ -6,6 +6,7 @@
>  , gmp ? null
>  , libmpc ? null
>  , mpfr ? null
> +, pahole ? null

```suggestion
, pahole
```
Please don't add new usages where packages can be overwritten to null
