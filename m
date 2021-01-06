From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tumpa: init at 0.1.1
Date: Wed, 06 Jan 2021 10:45:38 +0000
Message-ID: <108522.rc552501005@nixpkgs.nixlore.dev>
In-Reply-To: <108522.patch.d80b8a450493@nixpkgs.nixlore.dev>
References: <108522@nixpkgs.nixlore.dev> <108522.patch.d80b8a450493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108522#discussion_r552501005
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tumpa/default.nix b/pkgs/development/python-modules/tumpa/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    setuptools
> +    johnnycanencrypt
> +    pyside2
> +  ];
> +

Please add a pythonImportsCheck.
