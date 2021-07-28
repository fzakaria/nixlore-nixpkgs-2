From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.environmental-override: init at 0.1.2
Date: Wed, 28 Jul 2021 11:31:18 +0000
Message-ID: <131300.rc678215354@nixpkgs.nixlore.dev>
In-Reply-To: <131300.patch.e1e51730dd3b@nixpkgs.nixlore.dev>
References: <131300@nixpkgs.nixlore.dev> <131300.patch.e1e51730dd3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131300#discussion_r678215354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/environmental-override/default.nix b/pkgs/development/python-modules/environmental-override/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  pname = "environmental-override";
> +  version = "0.1.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1vhd37i6f8xh6kd61yxc2ynzgcln7v2p7fyzjmhbkdnws6gwfs6s";
> +  };
> +

Are there tests we can run? If not please disable running checks.

Please add a pythonImportsCheck.
