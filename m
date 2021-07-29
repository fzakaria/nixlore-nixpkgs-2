From: "nathanruiz" <nathanruiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.environmental-override: init at 0.1.2
Date: Thu, 29 Jul 2021 12:20:26 +0000
Message-ID: <131300.rc679098630@nixpkgs.nixlore.dev>
In-Reply-To: <131300.rc678215354@nixpkgs.nixlore.dev>
References: <131300@nixpkgs.nixlore.dev> <131300.rc678215354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131300#discussion_r679098630
X-GitHub-Login: nathanruiz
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

There aren't any tests, so I've set `doCheck` to `false`.

I've added a pythonImportsCheck.
