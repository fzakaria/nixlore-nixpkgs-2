From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.molecule{,-docker}: init
Date: Fri, 08 Oct 2021 07:22:47 +0000
Message-ID: <138849.rc724763076@nixpkgs.nixlore.dev>
In-Reply-To: <138849.rc724725180@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev> <138849.rc724725180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849#discussion_r724763076
X-GitHub-Login: rnhmjoj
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

It seems unreasonably specific, in such cases it's better to just remove the constraint.
