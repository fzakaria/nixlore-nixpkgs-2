From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 16:23:29 +0000
Message-ID: <113406.rc577752885@nixpkgs.nixlore.dev>
In-Reply-To: <113406.patch.27714804779c@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.patch.27714804779c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r577752885
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pook/default.nix b/pkgs/development/python-modules/pook/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  checkInputs = [
> +    nose
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    # Possible issue with Pytest 6
> +    "test_base_matcher_exceptions"

https://github.com/h2non/pook/issues/69
https://github.com/h2non/pook/commit/2071da27701c82ce02b015e01e2aa6fd203e7bb5
