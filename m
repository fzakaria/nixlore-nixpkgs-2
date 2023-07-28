From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.flet: init at 0.6.2
Date: Fri, 28 Jul 2023 15:18:20 +0000
Message-ID: <229482.rc1277689931@nixpkgs.nixlore.dev>
In-Reply-To: <229482.patch.8700f155c4b7@nixpkgs.nixlore.dev>
References: <229482@nixpkgs.nixlore.dev> <229482.patch.8700f155c4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229482#discussion_r1277689931
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/repath/default.nix b/pkgs/development/python-modules/repath/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    hash = "sha256-gpITm6xqDkP9nXBgXU6NrrJdRmcuSE7TGiTHzgrvD7c=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    six
> +  ];
> +
> +  pythonImportsCheck = [

Also add `nativeCheckInputs`.
