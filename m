From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pycritty: init at 0.3.5
Date: Sat, 26 Jun 2021 06:25:33 +0000
Message-ID: <128166.rc659127723@nixpkgs.nixlore.dev>
In-Reply-To: <128166.patch.0b99ed93f941@nixpkgs.nixlore.dev>
References: <128166@nixpkgs.nixlore.dev> <128166.patch.0b99ed93f941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128166#discussion_r659127723
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycritty/default.nix b/pkgs/development/python-modules/pycritty/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1lrmd4a1ps3h9z0pndfjfrd2qa7v3abd6np75fd2q2ffsqv7ar6x";
> +  };
> +
> +  # The package does not include any tests to run
> +  doCheck = false;

Could we do a `pythonImportsCheck = [ "pycritty" ];`?
