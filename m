From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frei0r: 1.7.0 -> 1.8.0, and fix/add cudaSupport
Date: Mon, 08 May 2023 22:01:38 +0000
Message-ID: <226666.rc1187933258@nixpkgs.nixlore.dev>
In-Reply-To: <226666.patch.32c0ee74f171@nixpkgs.nixlore.dev>
References: <226666@nixpkgs.nixlore.dev> <226666.patch.32c0ee74f171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226666#discussion_r1187933258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
> @@ -1,26 +1,34 @@
> [...]
> +, stdenv
> +, fetchurl
> +, cairo
> +, cmake
> +, opencv
> +, pcre
> +, pkg-config
> +, cudaSupport ? (config.cudaSupport or false)

```suggestion
, cudaSupport ? config.cudaSupport or false
```
