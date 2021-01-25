From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openjpeg_1: drop
Date: Mon, 25 Jan 2021 01:15:27 +0000
Message-ID: <110706.rc563416830@nixpkgs.nixlore.dev>
In-Reply-To: <110706.patch.e0dd8c616688@nixpkgs.nixlore.dev>
References: <110706@nixpkgs.nixlore.dev> <110706.patch.e0dd8c616688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110706#discussion_r563416830
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -401,6 +401,7 @@ mapAliases ({
>    oblogout = throw "oblogout has been removed from nixpkgs, as it's archived upstream."; # added 2019-12-10
>    opencl-icd = ocl-icd; # added 2017-01-20
>    openexr_ctl = ctl; # added 2018-04-25
> +  openjpeg_1 = throw "openjpeg_1 has been removed, use openjpeg_2 instead";

```suggestion
  openjpeg_1 = throw "openjpeg_1 has been removed, use openjpeg_2 instead"; # added 2021-01-24
```
