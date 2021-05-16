From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libical: fix darwin build
Date: Sun, 16 May 2021 23:26:06 +0000
Message-ID: <123286.rc633153906@nixpkgs.nixlore.dev>
In-Reply-To: <123286.patch.eb401e85209d@nixpkgs.nixlore.dev>
References: <123286@nixpkgs.nixlore.dev> <123286.patch.eb401e85209d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123286#discussion_r633153906
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libical/default.nix b/pkgs/development/libraries/libical/default.nix
> @@ -12,6 +12,7 @@
>  , libical
>  , python3
>  , tzdata
> +, fixDarwinDylibNames
>  , introspectionSupport ? stdenv.buildPlatform == stdenv.hostPlatform
>  , gobject-introspection ? null
>  , vala ? null

```suggestion
, gobject-introspection
, vala
```

and the assert can be removed.
