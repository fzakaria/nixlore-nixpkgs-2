From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Thu, 25 Jun 2020 22:46:19 +0000
Message-ID: <91523.rc445879209@nixpkgs.nixlore.dev>
In-Reply-To: <91523.rc445875467@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev> <91523.rc445875467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523#discussion_r445879209
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/MeshLabXML/default.nix b/pkgs/development/python-modules/MeshLabXML/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pythonOlder,
> +  lib,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "MeshLabXML";
> +  version = "2018.3";
> +  name = "${pname}-${version}";

Sorry, leftover from when I wrote this first (before `pname`).
