From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.jupyterhub: 1.5.0 -> 4.0.0
Date: Wed, 28 Jun 2023 11:57:57 +0000
Message-ID: <235828.rc1245104043@nixpkgs.nixlore.dev>
In-Reply-To: <235828.patch.535180c612ab@nixpkgs.nixlore.dev>
References: <235828@nixpkgs.nixlore.dev> <235828.patch.535180c612ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235828#discussion_r1245104043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jupyterhub/default.nix b/pkgs/development/python-modules/jupyterhub/default.nix
> @@ -151,14 +168,37 @@ buildPythonPackage rec {
> [...]
>      "test_connection_notebook_wrong_certs"
> +    # AttributeError: 'coroutine' object...
> +    "test_valid_events"
> +    "test_invalid_events"
> +    "test_user_group_roles"
> +  ];
> +
> +  disabledTestPaths = [

This should get a comment
