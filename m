From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] CloudCompare, pdal, libe57format, MeshLabXML
Date: Fri, 26 Jun 2020 13:06:56 +0000
Message-ID: <91523.rc446172019@nixpkgs.nixlore.dev>
In-Reply-To: <91523.rc446065471@nixpkgs.nixlore.dev>
References: <91523@nixpkgs.nixlore.dev> <91523.rc446065471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91523#discussion_r446172019
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/meshlabxml/default.nix b/pkgs/development/python-modules/meshlabxml/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  lib,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "MeshLabXML";
> +  version = "2018.3";
> +
> +  disabled = pythonOlder "2.7";

Done.
