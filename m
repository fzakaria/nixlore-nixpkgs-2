From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: flask-restx: init at 0.2.0
Date: Wed, 05 Aug 2020 05:00:36 +0000
Message-ID: <94590.rc465473692@nixpkgs.nixlore.dev>
In-Reply-To: <94590.patch.24058b5d0830@nixpkgs.nixlore.dev>
References: <94590@nixpkgs.nixlore.dev> <94590.patch.24058b5d0830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94590#discussion_r465473692
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-restx/default.nix b/pkgs/development/python-modules/flask-restx/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  ] ++ lib.optional isPy27 enum34;
> +
> +  doCheck = false;
> +
> +  meta = {
> +    homepage = "https://github.com/python-restx/flask-restx";
> +    description = "Flask-RESTX is an extension for Flask that adds support for quickly building REST APIs";
> +    license = lib.licenses.bsd3;

please add yourself as maintainer
