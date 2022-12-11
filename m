From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/lib-functions: remove warnings, add `versions`, `cli`
Date: Sun, 11 Dec 2022 16:50:09 +0000
Message-ID: <205643.rc1045264345@nixpkgs.nixlore.dev>
In-Reply-To: <205643.patch.ce952286ca8a@nixpkgs.nixlore.dev>
References: <205643@nixpkgs.nixlore.dev> <205643.patch.ce952286ca8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205643#discussion_r1045264345
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/doc-support/lib-function-locations.nix b/doc/doc-support/lib-function-locations.nix
> @@ -1,4 +1,4 @@
> -{ pkgs ? (import ./.. { }), nixpkgs ? { }}:
> +{ pkgs ? (import ./.. { }), nixpkgs ? { }, libsets }:

```suggestion
{ pkgs, nixpkgs, libsets }:
```

I don't think this file will be auto-called, making the default both duplicated and dead code.
