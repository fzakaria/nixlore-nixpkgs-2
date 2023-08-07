From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: remove suggestion about the order of arguments
Date: Mon, 07 Aug 2023 14:03:54 +0000
Message-ID: <247424.rc1285913421@nixpkgs.nixlore.dev>
In-Reply-To: <247424.r1565404479@nixpkgs.nixlore.dev>
References: <247424@nixpkgs.nixlore.dev> <247424.r1565404479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247424#discussion_r1285913421
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -196,7 +196,20 @@
> [...]
> +  1. `lib`;
> +  2. `stdenv`;
> +  3. builders (e.g. `buildPythonPackage`, `mkDerivation`, `buildGoModule`);
> +  4. fetchers (e.g. `fetchurl`, `fetchpatch`, `fetchFromGitHub`);
> +  5. all the remaining arguments (i.e. those that don't fit the other items);
> +  6. options (e.g. `extraModules`);
> +  7. Boolean flags (e.g. `enableSDL`);
> +  8. `buildPackages`;

I will put this before the other items, to be sure, between 4 and 5.
