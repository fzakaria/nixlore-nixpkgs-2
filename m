From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Python: be explicit on whether it is python2 or python3 that is used
Date: Thu, 25 Mar 2021 19:09:57 +0000
Message-ID: <117593.rc601770701@nixpkgs.nixlore.dev>
In-Reply-To: <117593.patch.e9e4ca6b4ae4@nixpkgs.nixlore.dev>
References: <117593@nixpkgs.nixlore.dev> <117593.patch.e9e4ca6b4ae4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117593#discussion_r601770701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/libnl/default.nix b/pkgs/os-specific/linux/libnl/default.nix
> @@ -1,5 +1,5 @@
>  { stdenv, file, lib, fetchFromGitHub, autoreconfHook, bison, flex, pkg-config
> -, pythonSupport ? false, swig ? null, python}:
> +, pythonSupport ? false, swig ? null, python ? null}:

Why should swig or python be null?
