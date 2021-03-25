From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Thu, 25 Mar 2021 23:41:03 +0000
Message-ID: <117593.rc601906836@nixpkgs.nixlore.dev>
In-Reply-To: <117593.rc601863177@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev> <117593.rc601863177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#discussion_r601906836
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gtklick/default.nix b/pkgs/applications/audio/gtklick/default.nix
> @@ -1,6 +1,6 @@
> -{ lib, fetchurl, pythonPackages, gettext, klick}:
> +{ lib, fetchurl, python2Packages, gettext, klick}:
>  
> -pythonPackages.buildPythonApplication rec {
> +python2Packages.buildPythonApplication rec {

hmm.. I gave it a try. Builds, but crashes on run: https://github.com/wamserma/nixpkgs/tree/gtklick-py3
