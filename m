From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Chromium BSU game
Date: Tue, 16 Mar 2021 13:26:05 +0000
Message-ID: <116460.rc595165445@nixpkgs.nixlore.dev>
In-Reply-To: <116460.patch.5d0b55cc00da@nixpkgs.nixlore.dev>
References: <116460@nixpkgs.nixlore.dev> <116460.patch.5d0b55cc00da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116460#discussion_r595165445
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glpng/default.nix b/pkgs/development/libraries/glpng/default.nix
> @@ -0,0 +1,38 @@
> +{ lib
> +, stdenv
> +, fetchFromRepoOrCz
> +, pkg-config
> +, cmake
> +, libGL
> +, libpng

```suggestion
, cmake
, libGL
, libpng
, pkg-config
```
