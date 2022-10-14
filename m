From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mozlz4a: enable build on Darwin
Date: Fri, 14 Oct 2022 17:11:13 +0000
Message-ID: <196021.rc995969059@nixpkgs.nixlore.dev>
In-Reply-To: <196021.patch.7d0a8f68cb7e@nixpkgs.nixlore.dev>
References: <196021@nixpkgs.nixlore.dev> <196021.patch.7d0a8f68cb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196021#discussion_r995969059
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/mozlz4a/default.nix b/pkgs/tools/compression/mozlz4a/default.nix
> @@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
>      description = "A script to handle Mozilla's mozlz4 files";
>      license = lib.licenses.bsd2;
>      maintainers = [lib.maintainers.raskin];
> -    platforms = lib.platforms.linux;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

```suggestion
    platforms = lib.platforms.unix;
```
