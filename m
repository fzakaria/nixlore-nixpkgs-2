From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reflink: init at 0.2.1
Date: Sat, 02 Jan 2021 09:46:49 +0000
Message-ID: <108203.rc550864500@nixpkgs.nixlore.dev>
In-Reply-To: <108203.rc550859492@nixpkgs.nixlore.dev>
References: <108203@nixpkgs.nixlore.dev> <108203.rc550859492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108203#discussion_r550864500
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reflink/default.nix b/pkgs/development/python-modules/reflink/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "0.2.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-ySU1gtskQTv9cDq/wbKkneePMbSQcjnyhumhkpoebjo=";
> +  };
> +
> +  propagatedBuildInputs = [ cffi pytestrunner ];

I thought so too, but remove it from `propagatedBuildInputs` and the package doesn't build, for some reason.
