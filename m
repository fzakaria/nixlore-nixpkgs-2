From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3scanner: init at 2.0.2
Date: Wed, 13 Sep 2023 21:59:43 +0000
Message-ID: <225164.rc1325119341@nixpkgs.nixlore.dev>
In-Reply-To: <225164.patch.c80e00b04abd@nixpkgs.nixlore.dev>
References: <225164@nixpkgs.nixlore.dev> <225164.patch.c80e00b04abd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225164#discussion_r1325119341
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/s3scanner/default.nix b/pkgs/tools/security/s3scanner/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +buildPythonApplication rec {
> +  pname = "S3Scanner";
> +  version = "2.0.2";
> +
> +  format = "pyproject";
> +
> +  src = fetchPypi {

you should use the github mirror since Pypi dosn't include tests
