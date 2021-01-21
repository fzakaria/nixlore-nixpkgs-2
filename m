From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stenc: 1.0.7 -> 1.0.8
Date: Thu, 21 Jan 2021 16:31:03 +0000
Message-ID: <99418.rc562021512@nixpkgs.nixlore.dev>
In-Reply-To: <99418.patch.5dd1286cfa7e@nixpkgs.nixlore.dev>
References: <99418@nixpkgs.nixlore.dev> <99418.patch.5dd1286cfa7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99418#discussion_r562021512
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/stenc/default.nix b/pkgs/tools/backup/stenc/default.nix
> @@ -1,14 +1,29 @@
> -{ lib, stdenv, fetchFromGitHub }:
> +{ lib
> +, stdenv
> +, fetchFromGitHub
> +, autoconf
> +, automake

```suggestion
```
