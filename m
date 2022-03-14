From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Mon, 14 Mar 2022 17:52:30 +0000
Message-ID: <163582.rc826230643@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.2dfbdb27d5ff@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.2dfbdb27d5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r826230643
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/codesearch/default.nix b/pkgs/tools/text/codesearch/default.nix
> @@ -1,24 +1,22 @@
> [...]
> -{ lib, buildGoPackage, fetchgit }:
> +{ lib, buildGoPackage, fetchFromGitHub }:
>  
>  buildGoPackage rec {
>    pname = "codesearch";
> -  version = "20150717-${lib.strings.substring 0 7 rev}";
> -  rev = "a45d81b686e85d01f2838439deaf72126ccd5a96";
> +  version = "unstable-2015-07-17";

```suggestion
  version = "1.0.0";
```
