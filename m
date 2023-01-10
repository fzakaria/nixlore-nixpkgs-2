From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.edlib: init at 1.3.9
Date: Tue, 10 Jan 2023 21:29:50 +0000
Message-ID: <192695.rc1066365396@nixpkgs.nixlore.dev>
In-Reply-To: <192695.rc1066359970@nixpkgs.nixlore.dev>
References: <192695@nixpkgs.nixlore.dev> <192695.rc1066359970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192695#discussion_r1066365396
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/edlib/default.nix b/pkgs/development/python-modules/edlib/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +, edlib
> +, cython
> +, python
> +}:
> +
> +buildPythonPackage {
> +  inherit (edlib) pname src meta;
> +  version = "1.3.9";

The issue is the python and c++ version numbers in the source tree don't match (the python bindings are released more frequently it seems).
