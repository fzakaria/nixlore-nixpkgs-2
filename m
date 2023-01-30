From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add a bunch of riscv-related packages
Date: Mon, 30 Jan 2023 03:46:31 +0000
Message-ID: <213222.rc1090150673@nixpkgs.nixlore.dev>
In-Reply-To: <213222.patch.63691625a558@nixpkgs.nixlore.dev>
References: <213222@nixpkgs.nixlore.dev> <213222.patch.63691625a558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213222#discussion_r1090150673
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytablewriter/default.nix b/pkgs/development/python-modules/pytablewriter/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +buildPythonPackage rec {
> +  pname = "pytablewriter";
> +  version = "0.64.2";
> +
> +  propagatedBuildInputs = [ dataproperty mbstrdecoder pathvalidate setuptools tabledata tcolorpy typepy ];
> +
> +  doCheck = false;

Same here
