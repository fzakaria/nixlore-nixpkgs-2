From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorstore: init at 0.1.22
Date: Tue, 04 Jul 2023 20:21:33 +0000
Message-ID: <186656.rc1252336112@nixpkgs.nixlore.dev>
In-Reply-To: <186656.patch.9eadbcafdbc6@nixpkgs.nixlore.dev>
References: <186656@nixpkgs.nixlore.dev> <186656.patch.9eadbcafdbc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186656#discussion_r1252336112
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorstore/default.nix b/pkgs/development/python-modules/tensorstore/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  buildPythonPackage,
> +  fetchPypi,
> +  numpy,
> +  setuptools-scm,
> +}:
> +buildPythonPackage rec {
> +  buildInputs = [setuptools-scm];
> +  checkInputs = [pytestCheckHook];

`pytestCheckHook` needs to be added to list of arguments to this file
