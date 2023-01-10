From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.edlib: init at 1.3.9
Date: Tue, 10 Jan 2023 21:22:15 +0000
Message-ID: <192695.rc1066359970@nixpkgs.nixlore.dev>
In-Reply-To: <192695.patch.cbb3c5763675@nixpkgs.nixlore.dev>
References: <192695@nixpkgs.nixlore.dev> <192695.patch.cbb3c5763675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192695#discussion_r1066359970
X-GitHub-Login: jbedo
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

If using the latest release instead of unstable then this version can be inherited too.
