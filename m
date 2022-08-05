From: "ofek" <ofek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: init at 1.3.1
Date: Fri, 05 Aug 2022 20:07:59 +0000
Message-ID: <185214.rc939185936@nixpkgs.nixlore.dev>
In-Reply-To: <185214.patch.d6b6e4fa6b68@nixpkgs.nixlore.dev>
References: <185214@nixpkgs.nixlore.dev> <185214.patch.d6b6e4fa6b68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185214#discussion_r939185936
X-GitHub-Login: ofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/hatch/default.nix b/pkgs/development/tools/hatch/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {
> +  pname = "hatch";
> +  version = "1.3.1";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {

Please use fetchPypi like https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/hatchling/default.nix
