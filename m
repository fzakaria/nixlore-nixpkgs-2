From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.vsc-leetcode-cli: use buildNpmPackage
Date: Thu, 31 Aug 2023 15:26:22 +0000
Message-ID: <252441.rc1311811230@nixpkgs.nixlore.dev>
In-Reply-To: <252441.r1605033378@nixpkgs.nixlore.dev>
References: <252441@nixpkgs.nixlore.dev> <252441.r1605033378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252441#discussion_r1311811230
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/vsc-leetcode-cli/default.nix b/pkgs/applications/misc/vsc-leetcode-cli/default.nix
> @@ -0,0 +1,25 @@
> +{ buildNpmPackage, fetchFromGitHub, lib, ... }:
> +
> +buildNpmPackage rec {
> +  pname = "vsc-leetcode-cli";
> +  version = "2021-04-11-unstable";

```suggestion
  version = "unstable-2021-04-11";
```
