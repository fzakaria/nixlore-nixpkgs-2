From: "ilpianista" <ilpianista@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Fri, 08 Oct 2021 07:21:12 +0000
Message-ID: <138849.rc724762074@nixpkgs.nixlore.dev>
In-Reply-To: <138849.rc724725180@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.rc724725180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r724762074
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/molecule/default.nix b/pkgs/development/python-modules/molecule/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +, pyyaml
> +, selinux-python
> +, subprocess-tee
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "molecule";
> +  version = "3.3.1";

I couldn't respect the `subprocess-tee` version requirement and thus I went down in the releases until I found a compatible version (which is 3.3.1). Same for `molecule-docker`: latest version requires `molecule > 3.4` and then I had to go down in the releases until I found a version compatible with `molecule 3.3.1`.
