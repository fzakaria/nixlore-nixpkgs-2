From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prisma: 3.2.0 -> 3.4.0
Date: Wed, 03 Nov 2021 09:59:23 +0000
Message-ID: <144268.rc741771166@nixpkgs.nixlore.dev>
In-Reply-To: <144268.patch.db3faeea8ee8@nixpkgs.nixlore.dev>
References: <144268@nixpkgs.nixlore.dev> <144268.patch.db3faeea8ee8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144268#discussion_r741771166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/default.nix b/pkgs/development/node-packages/default.nix
> @@ -298,24 +298,22 @@ let
> [...]
> -          version = "3.2.0-34.afdab2f10860244038c4e32458134112852d4dad";
> -          src = fetchurl {
> -            url = "https://registry.npmjs.org/@prisma/engines/-/engines-3.2.0-34.afdab2f10860244038c4e32458134112852d4dad.tgz";
> -            sha512 = "sha512-MiZORXXsGORXTF9RqqKIlN/2ohkaxAWTsS7qxDJTy5ThTYLrXSmzxTSohM4qN/AI616B+o5WV7XTBhjlPKSufg==";
> -          };
> -        }
> -      ];
> +      dependencies = [rec {

```suggestion
      dependencies = [ rec {
```
