From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask-yarn: init at 0.8.1
Date: Tue, 14 Sep 2021 04:26:21 +0000
Message-ID: <91267.rc707898956@nixpkgs.nixlore.dev>
In-Reply-To: <91267.patch.124e2062c591@nixpkgs.nixlore.dev>
References: <91267@nixpkgs.nixlore.dev> <91267.patch.124e2062c591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91267#discussion_r707898956
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dask-yarn/default.nix b/pkgs/development/python-modules/dask-yarn/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +buildPythonPackage rec {
> +  version = "0.8.1";
> +  pname = "dask-yarn";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vdlzk3sgi77hpfl3k89ln6qk2m6zqb8hdfcrgw08q6awb97rfj4";
> +  };

Would it be possible to fetchFromGitHub instead? Usually that way you get more tests etc
