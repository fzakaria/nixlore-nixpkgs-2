From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyspinel: fix build
Date: Fri, 26 Jun 2020 12:05:05 +0000
Message-ID: <90108.rc446142651@nixpkgs.nixlore.dev>
In-Reply-To: <90108.rc445832813@nixpkgs.nixlore.dev>
References: <90108@nixpkgs.nixlore.dev> <90108.rc445832813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90108#discussion_r446142651
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyspinel/default.nix b/pkgs/development/python-modules/pyspinel/default.nix
> @@ -1,15 +1,23 @@
> [...]
> +{ lib, buildPythonPackage, fetchFromGitHub
> +, future, pyserial, ipaddress
> +}:
>  
>  buildPythonPackage rec {
>    pname = "pyspinel";
> -  version = "1.0.1";
> +  version = "unstable-2020-06-19";  # no versioned release since 2018

Apologies, will be more diligent checking and annotating the Py2 compatibility of packages
