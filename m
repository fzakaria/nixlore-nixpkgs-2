From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixing/adding python27 derivations
Date: Fri, 31 Jul 2020 07:40:26 +0000
Message-ID: <93978.rc463454558@nixpkgs.nixlore.dev>
In-Reply-To: <93978.rc463449601@nixpkgs.nixlore.dev>
References: <93978@nixpkgs.nixlore.dev> <93978.rc463449601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93978#discussion_r463454558
X-GitHub-Login: FRidh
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

Actually I did use `2.nix` initially because it made it easier to find the expressions used by Python 2, but given certain Python 3.x also need it, it did not make much sense to keep it.
