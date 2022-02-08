From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gd: enable AVIF support
Date: Tue, 08 Feb 2022 19:33:45 +0000
Message-ID: <158698.rc801990343@nixpkgs.nixlore.dev>
In-Reply-To: <158698.patch.97c44a4b0745@nixpkgs.nixlore.dev>
References: <158698@nixpkgs.nixlore.dev> <158698.patch.97c44a4b0745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158698#discussion_r801990343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gd/default.nix b/pkgs/development/libraries/gd/default.nix
> @@ -9,6 +9,7 @@
>  , libwebp ? null
>  , libtiff ? null
>  , libXpm ? null
> +, libavif ? null

```suggestion
, libavif
```
`? null` is legacy when callPackage didn't exist. Could you also remove the others?
