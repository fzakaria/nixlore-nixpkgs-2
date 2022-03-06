From: "n0emis" <n0emis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbox: init at 3.1.10
Date: Sun, 06 Mar 2022 01:43:06 +0000
Message-ID: <162624.rc820167348@nixpkgs.nixlore.dev>
In-Reply-To: <162624.rc820135461@nixpkgs.nixlore.dev>
References: <162624@nixpkgs.nixlore.dev> <162624.rc820135461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162624#discussion_r820167348
X-GitHub-Login: n0emis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-material-extensions/default.nix b/pkgs/development/python-modules/mkdocs-material-extensions/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "1.0.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "bfd24dfdef7b41c312ede42648f9eb83476ea168ec163b613f9abd12bbfddba2";
> +  };
> +
> +  doCheck = false;

there would be a circular dependency with mkdocs-material when I would enable tests here
