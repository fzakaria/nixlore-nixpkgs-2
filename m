From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitch: fix nerdfont icons
Date: Tue, 06 Jun 2023 15:20:50 +0000
Message-ID: <235775.rc1219847179@nixpkgs.nixlore.dev>
In-Reply-To: <235775.patch.62b096f70533@nixpkgs.nixlore.dev>
References: <235775@nixpkgs.nixlore.dev> <235775.patch.62b096f70533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235775#discussion_r1219847179
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nitch/default.nix b/pkgs/tools/misc/nitch/default.nix
> @@ -15,6 +15,10 @@ nimPackages.buildNimPackage rec {
>        url = "https://github.com/unxsh/nitch/commit/6831cf96144f58c4da298a0bc9b50d33056f6c08.patch";
>        sha256 = "sha256-uZUzUBLHBsssNqDxZ0NuTRMN9/gBxIlIiGgQkqCqEFc=";
>      })
> +    (fetchpatch {
> +      url = "https://github.com/ssleert/nitch/commit/ff10dea47dbc4d9736bd839b87869f53166cf395.patch";
> +      sha256 = "sha256-n7JtI1Td0xMqhuScnMvxTkbY2I+l+FcUTz7aytxFasE=";

```suggestion
      hash = "sha256-n7JtI1Td0xMqhuScnMvxTkbY2I+l+FcUTz7aytxFasE=";
```
