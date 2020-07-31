From: "jpgu-epam" <jpgu-epam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing/adding python27 derivations
Date: Fri, 31 Jul 2020 10:55:20 +0000
Message-ID: <93978.rc463544205@nixpkgs.nixlore.dev>
In-Reply-To: <93978.rc463449601@nixpkgs.nixlore.dev>
References: <93978@nixpkgs.nixlore.dev> <93978.rc463449601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93978#discussion_r463544205
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinxcontrib-blockdiag/2.nix b/pkgs/development/python-modules/sphinxcontrib-blockdiag/2.nix
> @@ -0,0 +1,36 @@
> [...]
> +, sphinx-testing
> +, sphinx
> +, blockdiag
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinxcontrib-blockdiag";
> +  version = "1.5.5";

> generally the convention of `<num>.nix` follows the major version number of the package, not the interpreter version, this file should be `sphinxcontrib-blockdiag/1.nix`

ACK
