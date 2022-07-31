From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.etils: init at 0.6.0
Date: Sun, 31 Jul 2022 00:24:31 +0000
Message-ID: <183052.rc933907515@nixpkgs.nixlore.dev>
In-Reply-To: <183052.rc933861229@nixpkgs.nixlore.dev>
References: <183052@nixpkgs.nixlore.dev> <183052.rc933861229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183052#discussion_r933907515
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/etils/default.nix b/pkgs/development/python-modules/etils/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +    pytest-xdist
> +    pytestCheckHook
> +    yapf
> +  ]
> +  ++ passthru.optional-dependencies.all;
> +
> +  disabledTests = [
> +    "test_repr"

Good call. I did some investigation and added comments.
