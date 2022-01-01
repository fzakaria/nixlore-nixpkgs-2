From: "ndl" <ndl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.treeo: init at 0.0.9
Date: Sat, 01 Jan 2022 12:09:00 +0000
Message-ID: <152975.rc777105134@nixpkgs.nixlore.dev>
In-Reply-To: <152975.rc777049237@nixpkgs.nixlore.dev>
References: <152975@nixpkgs.nixlore.dev> <152975.rc777049237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152975#discussion_r777105134
X-GitHub-Login: ndl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/treeo/default.nix b/pkgs/development/python-modules/treeo/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "treeo";
> +  version = "0.0.9";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "cgarciae";
> +    repo = "${pname}";

Done.
