From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/43] treewide: start marking packages broken
Date: Fri, 20 May 2022 13:09:25 +0000
Message-ID: <173671.rc878127070@nixpkgs.nixlore.dev>
In-Reply-To: <173671.patch.223184228cbc@nixpkgs.nixlore.dev>
References: <173671@nixpkgs.nixlore.dev> <173671.patch.223184228cbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173671#discussion_r878127070
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awless/default.nix b/pkgs/tools/virtualization/awless/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, buildGoPackage, fetchFromGitHub }:
> +{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
>  
>  buildGoPackage rec {
>    pname = "awless";

> Bluntly said unfortunately, this project has stopped, no development is done on it and it is not worth submitting PRs. I was a contributor but I am no longer in the company (Wallix)

2021-06-02

https://github.com/wallix/awless/issues/297#issuecomment-853186227

last commit was 2018-12-10!

---

I think we should probably remove awless

The maintainers of this derivation haven't committed to nixpkgs since 2017 and 2019 respectively although @swdunlop has commented recently so :wave:
Any thoughts?
