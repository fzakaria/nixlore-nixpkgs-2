From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djhtml: init at 3.0.5
Date: Sun, 19 Mar 2023 11:09:09 +0000
Message-ID: <221007.rc1141333787@nixpkgs.nixlore.dev>
In-Reply-To: <221007.rc1134510848@nixpkgs.nixlore.dev>
References: <221007@nixpkgs.nixlore.dev> <221007.rc1134510848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221007#discussion_r1141333787
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/djhtml/default.nix b/pkgs/development/python-modules/djhtml/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  pname = "djhtml";
> +  version = "3.0.5";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-84/U59V1U4snkcXKorVMU5etwI+PjSZYU+Ha+oojmuk=";
> +  };
> +

The `pythonImportsCheck` would still work or at least it does most of the time.

If the primary use case is not as module then use `toPythonApplication` in `all-packages.nix`.
