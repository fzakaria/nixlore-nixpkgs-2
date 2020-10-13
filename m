From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] portmod: init at 2.0_beta7
Date: Tue, 13 Oct 2020 15:43:29 +0000
Message-ID: <98093.rc504059452@nixpkgs.nixlore.dev>
In-Reply-To: <98093.patch.9c17a5448b66@nixpkgs.nixlore.dev>
References: <98093@nixpkgs.nixlore.dev> <98093.patch.9c17a5448b66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98093#discussion_r504059452
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
> @@ -0,0 +1,60 @@
> +{ stdenv, lib, buildPythonPackage, fetchFromGitHub, pytest, p7zip, unzip,
> +  cabextract, zip, zopfli, lzip, zpaq, gnutar, gnugrep, diffutils, file,
> +  gzip, bzip2, xz}:
> +
> +# unrar is unfree, as well as 7z with unrar support, not including it (patool doesn't support unar)
> +
> +let
> +  compression-utility = [

```suggestion
  compression-utilities = [
```
