From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weka: use openjdk11
Date: Sat, 05 Nov 2022 22:20:35 +0000
Message-ID: <199747.rc1014733275@nixpkgs.nixlore.dev>
In-Reply-To: <199747.r1169508974@nixpkgs.nixlore.dev>
References: <199747@nixpkgs.nixlore.dev> <199747.r1169508974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199747#discussion_r1014733275
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/weka/default.nix b/pkgs/applications/science/math/weka/default.nix
> @@ -1,4 +1,4 @@
> -{ lib, stdenv, fetchurl, jre, unzip, makeWrapper }:
> +{ lib, stdenv, fetchurl, jdk11, unzip, makeWrapper }:

```suggestion
{ lib, stdenv, fetchurl, jdk, unzip, makeWrapper }:
```
