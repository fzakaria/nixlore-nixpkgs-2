From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ansible 2.11
Date: Sun, 23 May 2021 16:25:29 +0000
Message-ID: <123411.rc637570066@nixpkgs.nixlore.dev>
In-Reply-To: <123411.patch.23414c5026bd@nixpkgs.nixlore.dev>
References: <123411@nixpkgs.nixlore.dev> <123411.patch.23414c5026bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123411#discussion_r637570066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/resolvelib/default.nix b/pkgs/development/python-modules/resolvelib/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  disabledTestPaths = [
> +    # missing dependency commentjson
> +    "tests/functional/cocoapods/test_resolvers_cocoapods.py"

You can cherry-pick https://github.com/SuperSandro2000/nixpkgs/commit/415e2b44c6f9fe885d0a83cd683833dcce20f213 from me.
