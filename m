From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.reflink: init at 0.2.1
Date: Sat, 02 Jan 2021 08:38:45 +0000
Message-ID: <108203.rc550859492@nixpkgs.nixlore.dev>
In-Reply-To: <108203.patch.a1668d0d7b48@nixpkgs.nixlore.dev>
References: <108203@nixpkgs.nixlore.dev> <108203.patch.a1668d0d7b48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108203#discussion_r550859492
X-GitHub-Login: SuperSandro2000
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

pytestrunner is probably only a installInputs.
