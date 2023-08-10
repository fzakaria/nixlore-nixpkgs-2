From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: remove suggestion about the order of arguments
Date: Thu, 10 Aug 2023 18:16:55 +0000
Message-ID: <247424.rc1290513829@nixpkgs.nixlore.dev>
In-Reply-To: <247424.rc1290473248@nixpkgs.nixlore.dev>
References: <247424@nixpkgs.nixlore.dev> <247424.rc1290473248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247424#discussion_r1290513829
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/contributing/coding-conventions.chapter.md b/doc/contributing/coding-conventions.chapter.md
> @@ -196,7 +196,23 @@
> [...]
> -- Arguments should be listed in the order they are used, with the exception of `lib`, which always goes first.
> +- The order of elements in the argument set must follow the convention below:
> +
> +  01. `lib`;
> +  02. `stdenv`;
> +  03. builders (`buildPythonPackage`, `mkDerivation`, `buildGoModule`);
> +  04. fetchers (`fetchurl`, `fetchpatch`, `fetchFromGitHub`);
> +  05. `buildPackages`;

Nice.
