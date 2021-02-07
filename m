From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nmigen, glasgow: update to unstable-2021-02-04
Date: Sun, 07 Feb 2021 02:07:57 +0000
Message-ID: <112210.rc571516833@nixpkgs.nixlore.dev>
In-Reply-To: <112210.patch.07107b1e5378@nixpkgs.nixlore.dev>
References: <112210@nixpkgs.nixlore.dev> <112210.patch.07107b1e5378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112210#discussion_r571516833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nmigen/default.nix b/pkgs/development/python-modules/nmigen/default.nix
> @@ -16,21 +17,21 @@
> [...]
> +    rev = "f7c2b9419f9de450be76a0e9cf681931295df65f";
> +    sha256 = "0cjs9wgmxa76xqmjhsw4fsb2mhgvd85jgs2mrjxqp6fwp8rlgnl1";
>    };
>  
>    nativeBuildInputs = [ setuptools_scm ];
>  
> -  propagatedBuildInputs = [ setuptools pyvcd jinja2 ];
> +  propagatedBuildInputs = [ setuptools pyvcd jinja2 importlib-resources ];

Please only require this for 3.9 https://github.com/nmigen/nmigen/blob/master/setup.py#L44.
