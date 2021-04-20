From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnomeExtensions.unite: 51 -> 52
Date: Tue, 20 Apr 2021 16:39:27 +0000
Message-ID: <119924.rc616857692@nixpkgs.nixlore.dev>
In-Reply-To: <119924.patch.8a97c4da7e7f@nixpkgs.nixlore.dev>
References: <119924@nixpkgs.nixlore.dev> <119924.patch.8a97c4da7e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119924#discussion_r616857692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/unite/default.nix b/pkgs/desktops/gnome-3/extensions/unite/default.nix
> @@ -1,13 +1,13 @@
>  { lib, stdenv, gnome3, fetchFromGitHub, xprop, glib }:
>  stdenv.mkDerivation rec {

```suggestion
{ lib, stdenv, gnome3, fetchFromGitHub, xprop, glib }:

stdenv.mkDerivation rec {
```
