From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.tensorstore: init at 0.1.22
Date: Tue, 16 Aug 2022 13:42:04 +0000
Message-ID: <186656.rc946794849@nixpkgs.nixlore.dev>
In-Reply-To: <186656.patch.9eadbcafdbc6@nixpkgs.nixlore.dev>
References: <186656@nixpkgs.nixlore.dev> <186656.patch.9eadbcafdbc6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186656#discussion_r946794849
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorstore/default.nix b/pkgs/development/python-modules/tensorstore/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "tensorstore";
> +  version = "0.1.22";
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-qQqytAtjXtThWh+a+dNLeQHlxYUGxdUOgK69aFDQtwA=";
> +  };
> +  buildInputs = [setuptools-scm];

Is this build dependency really required?
