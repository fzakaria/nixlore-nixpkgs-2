From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sov: fix default config location
Date: Sat, 25 Jun 2022 18:24:49 +0000
Message-ID: <178882.rc906711220@nixpkgs.nixlore.dev>
In-Reply-To: <178882.patch.24c7a13fde7c@nixpkgs.nixlore.dev>
References: <178882@nixpkgs.nixlore.dev> <178882.patch.24c7a13fde7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178882#discussion_r906711220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/sov/default.nix b/pkgs/tools/wayland/sov/default.nix
> @@ -14,6 +14,9 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-6FdZ3UToeIAARxrOqSWBX+ALrlr4s2J0bj9c3l9ZTyQ=";
>    };
>  
> +  prePatch = ''

```suggestion
  postPatch = ''
```
