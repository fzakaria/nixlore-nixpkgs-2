From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oelint-adv: init at 3.21.4
Date: Mon, 08 May 2023 14:02:31 +0000
Message-ID: <230566.rc1187487410@nixpkgs.nixlore.dev>
In-Reply-To: <230566.patch.9c5265ea2d47@nixpkgs.nixlore.dev>
References: <230566@nixpkgs.nixlore.dev> <230566.patch.9c5265ea2d47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230566#discussion_r1187487410
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oelint-parser/default.nix b/pkgs/development/python-modules/oelint-parser/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pythonRelaxDeps = true;
> +
> +  propagatedBuildInputs = [ regex ];
> +
> +  pythonImportsCheck = [ "oelint_parser" ];
> +
> +  # Currently fails due to various issues
> +  doCheck = false;

Can you link an upstream issue and be more precise why tests fail? In case of pytest adding `checkInputs = [ pytestCheckHook ]` is usually mandatory and might help solving issues :)
