From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-sync: unstable-2015-10-24 -> unstable-2021-07-14
Date: Thu, 15 Jul 2021 20:46:04 +0000
Message-ID: <130306.rc670793666@nixpkgs.nixlore.dev>
In-Reply-To: <130306.patch.36d34533d5fa@nixpkgs.nixlore.dev>
References: <130306@nixpkgs.nixlore.dev> <130306.patch.36d34533d5fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130306#discussion_r670793666
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-sync/default.nix b/pkgs/applications/version-management/git-and-tools/git-sync/default.nix
> @@ -1,15 +1,14 @@
> -{ lib, stdenv, fetchFromGitHub, coreutils, gnugrep, gnused, makeWrapper, git
> -}:
> +{ lib, stdenv, fetchFromGitHub, coreutils, git, gnugrep, gnused, makeWrapper, inotify-tools }:
>  
>  stdenv.mkDerivation rec {
>    pname = "git-sync";
> -  version = "20151024";
> +  version = "20210714";

```suggestion
  version = "unstable-2021-07-14";
```
