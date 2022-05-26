From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yutto: init at 2.0.0b13
Date: Thu, 26 May 2022 02:07:09 +0000
Message-ID: <173134.rc882253764@nixpkgs.nixlore.dev>
In-Reply-To: <173134.rc882052016@nixpkgs.nixlore.dev>
References: <173134@nixpkgs.nixlore.dev> <173134.rc882052016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173134#discussion_r882253764
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/biliass/default.nix b/pkgs/development/python-modules/biliass/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-kktK+6rLwYhkG7LiTBlgBbiIN8apweg4l8pJSTjKQU4=";
> +  };
> +
> +  propagatedBuildInputs = [ protobuf ];
> +
> +  pythonImportsCheck = [ pname ];

Done.
