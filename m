From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cope: init at unstable-2021-01-29
Date: Thu, 02 Sep 2021 18:31:19 +0000
Message-ID: <136306.rc701328184@nixpkgs.nixlore.dev>
In-Reply-To: <136306.rc700035218@nixpkgs.nixlore.dev>
References: <136306@nixpkgs.nixlore.dev> <136306.rc700035218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136306#discussion_r701328184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cope/default.nix b/pkgs/tools/misc/cope/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, fetchFromGitHub, perl, perlPackages, makeWrapper, }:
> +
> +perlPackages.buildPerlPackage rec {
> +  pname = "cope";
> +  version = "unstable-2021-01-29";

```suggestion
  version = "unstable-2015-01-29";
```
