From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cldr-annotations: 41.0 -> 42.0
Date: Mon, 31 Oct 2022 22:06:27 +0000
Message-ID: <196790.rc1009912935@nixpkgs.nixlore.dev>
In-Reply-To: <196790.patch.a8c76426460d@nixpkgs.nixlore.dev>
References: <196790@nixpkgs.nixlore.dev> <196790.patch.a8c76426460d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196790#discussion_r1009912935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cldr-annotations/default.nix b/pkgs/data/misc/cldr-annotations/default.nix
> @@ -1,18 +1,23 @@
>  { lib, fetchzip }:
>  
>  let
> -  version = "41.0";
> +  version = "42.0";
>  in fetchzip rec {
>    name = "cldr-annotations-${version}";

```suggestion
fetchzip rec {
  pname = "cldr-annotations";
  version = "42.0";
```
