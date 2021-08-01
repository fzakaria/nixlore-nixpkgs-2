From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: add `tags` argument
Date: Sun, 01 Aug 2021 08:13:17 +0000
Message-ID: <132190.rc680472146@nixpkgs.nixlore.dev>
In-Reply-To: <132190.rc680469964@nixpkgs.nixlore.dev>
References: <132190@nixpkgs.nixlore.dev> <132190.rc680469964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132190#discussion_r680472146
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -112,16 +112,6 @@ done
>  
>  Both `buildGoModule` and `buildGoPackage` can be tweaked to behave slightly differently, if the following attributes are used:
>  
> -### `buildFlagsArray` and `buildFlags`: {#ex-goBuildFlags-noarray}
> -
> -These attributes set build flags supported by `go build`. We recommend using `buildFlagsArray`.

Ah. There is already documentation for that!
