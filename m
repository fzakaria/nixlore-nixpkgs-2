From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sumo: 2.2.1 -> 2.2.4
Date: Sat, 08 May 2021 17:21:50 +0000
Message-ID: <122162.rc628774744@nixpkgs.nixlore.dev>
In-Reply-To: <122162.patch.9eb78203d32d@nixpkgs.nixlore.dev>
References: <122162@nixpkgs.nixlore.dev> <122162.patch.9eb78203d32d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122162#discussion_r628774744
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/castepxbin/default.nix b/pkgs/development/python-modules/castepxbin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, scipy
> +, pymatgen
> +, pytestCheckHook
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "castepxbin";
> +  version = "0.1.0";

I believe this was needed by other packages, thanks :)
