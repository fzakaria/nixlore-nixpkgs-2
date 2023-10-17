From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.vunit: init at 4.7.0
Date: Tue, 17 Oct 2023 16:49:24 +0000
Message-ID: <233474.rc1362464944@nixpkgs.nixlore.dev>
In-Reply-To: <233474.patch.3f28dd0fabbd@nixpkgs.nixlore.dev>
References: <233474@nixpkgs.nixlore.dev> <233474.patch.3f28dd0fabbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233474#discussion_r1362464944
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vunit/default.nix b/pkgs/development/python-modules/vunit/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, buildPythonPackage
> +, colorama
> +, fetchPypi
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "vunit";

There seems to be a naming conflict with [vunit](https://github.com/gcavalcante8808/vunit) on pypi
```suggestion
  pname = "vunit-hdl";
```
