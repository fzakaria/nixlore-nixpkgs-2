From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qownnotes: 21.7.4 -> 21.8.12
Date: Sun, 05 Sep 2021 02:02:07 +0000
Message-ID: <135941.rc702351617@nixpkgs.nixlore.dev>
In-Reply-To: <135941.patch.535609a15b57@nixpkgs.nixlore.dev>
References: <135941@nixpkgs.nixlore.dev> <135941.patch.535609a15b57@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135941#discussion_r702351617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/qownnotes/default.nix b/pkgs/applications/office/qownnotes/default.nix
> @@ -1,15 +1,18 @@
> -{ mkDerivation, lib, stdenv, fetchurl, qmake, qttools, qtbase, qtsvg, qtdeclarative, qtxmlpatterns, qtwebsockets, qtx11extras
> -, qtwayland }:
> +{ mkDerivation, lib, stdenv, fetchurl,
> +qmake, qttools, qtbase, qtsvg, qtdeclarative, qtxmlpatterns, qtwebsockets,
> +qtx11extras,
> +qtwayland

```suggestion
{ mkDerivation, lib, stdenv, fetchurl
, qmake, qttools, qtbase, qtsvg, qtdeclarative, qtxmlpatterns, qtwebsockets
, qtx11extras, qtwayland
```
