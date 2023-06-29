From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdesktopenv: 2.3.2 -> 2.5.1
Date: Thu, 29 Jun 2023 14:04:00 +0000
Message-ID: <240320.rc1246669584@nixpkgs.nixlore.dev>
In-Reply-To: <240320.patch.a5b7078a2d18@nixpkgs.nixlore.dev>
References: <240320@nixpkgs.nixlore.dev> <240320.patch.a5b7078a2d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240320#discussion_r1246669584
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cdesktopenv/default.nix b/pkgs/desktops/cdesktopenv/default.nix
> @@ -1,113 +1,74 @@
> [...]
> -      xrdb # session load
> -    ];
> -  };
> -in stdenv.mkDerivation rec {
> -  version = "2.3.2";
> +stdenv.mkDerivation rec {
> +  version = "2.5.1";
>    pname = "cde";

```suggestion
  pname = "cde";
  version = "2.5.1";
```
