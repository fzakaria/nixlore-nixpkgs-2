From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: add `tags` argument
Date: Wed, 04 Aug 2021 14:33:09 +0000
Message-ID: <132190.rc682674946@nixpkgs.nixlore.dev>
In-Reply-To: <132190.patch.3f4e9ae8e3d3@nixpkgs.nixlore.dev>
References: <132190@nixpkgs.nixlore.dev> <132190.patch.3f4e9ae8e3d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132190#discussion_r682674946
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.section.md b/doc/languages-frameworks/go.section.md
> @@ -112,16 +112,6 @@ done
>  
>  Both `buildGoModule` and `buildGoPackage` can be tweaked to behave slightly differently, if the following attributes are used:
>  
> -### `buildFlagsArray` and `buildFlags`: {#ex-goBuildFlags-noarray}

How do we want to deprecate it?
