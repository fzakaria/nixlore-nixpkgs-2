From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.etils: init at 0.6.0
Date: Sat, 30 Jul 2022 17:35:26 +0000
Message-ID: <183052.rc933861229@nixpkgs.nixlore.dev>
In-Reply-To: <183052.patch.07ed3ff369fa@nixpkgs.nixlore.dev>
References: <183052@nixpkgs.nixlore.dev> <183052.patch.07ed3ff369fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183052#discussion_r933861229
X-GitHub-Login: SuperSandro2000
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

It would be nice to add a comment why we need to disable those tests.
