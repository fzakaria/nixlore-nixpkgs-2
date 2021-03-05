From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Fri, 05 Mar 2021 21:26:57 +0000
Message-ID: <113406.rc588715115@nixpkgs.nixlore.dev>
In-Reply-To: <113406.rc586880845@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.rc586880845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r588715115
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/furl/default.nix b/pkgs/development/python-modules/furl/default.nix
> @@ -9,17 +16,27 @@ buildPythonPackage rec {
> [...]
> +    flake8
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +     # see https://github.com/gruns/furl/issues/121
> +    "join"
> +    # The following tests are failing on some installations

Comment updated
