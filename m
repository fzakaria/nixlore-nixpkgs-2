From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpib-ctypes: init at 0.3.0
Date: Tue, 08 Aug 2023 13:28:22 +0000
Message-ID: <231989.rc1287120574@nixpkgs.nixlore.dev>
In-Reply-To: <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
References: <231989@nixpkgs.nixlore.dev> <231989.patch.866601c98bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231989#discussion_r1287120574
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpib-ctypes/default.nix b/pkgs/development/python-modules/gpib-ctypes/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, pytestCheckHook
> +, pytest-runner
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gpib_ctypes";
> +  version = "0.3.0";
> +  disabled = pythonOlder "3.7";

```suggestion
    version = "0.3.0";
    format = "...."
  
  disabled = pythonOlder "3.7";
```
please add the spacing and set the format, for more information about the format look at the manual in the `buildPythonPackage parameter` section https://nixos.org/manual/nixpkgs/stable/
