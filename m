From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cldr-annotations: 40.0 -> 41.0
Date: Thu, 28 Apr 2022 13:38:38 +0000
Message-ID: <167914.rc860900166@nixpkgs.nixlore.dev>
In-Reply-To: <167914.patch.ff2aff2a1b6b@nixpkgs.nixlore.dev>
References: <167914@nixpkgs.nixlore.dev> <167914.patch.ff2aff2a1b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167914#discussion_r860900166
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/cldr-annotations/default.nix b/pkgs/data/misc/cldr-annotations/default.nix
> @@ -1,18 +1,18 @@
> [...]
>  let
> -  version = "40.0";
> +  version = "41.0";
>  in fetchzip rec {
>    name = "cldr-annotations-${version}";
>  
> -  url = "https://unicode.org/Public/cldr/40/cldr-common-${version}.zip";
> +  url = "https://unicode.org/Public/cldr/41/cldr-common-${version}.zip";

```suggestion
  url = "https://unicode.org/Public/cldr/${lib.versions.major version}/cldr-common-${version}.zip";
```
