From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Package.mocket: 3.9.39 -> 3.9.40
Date: Wed, 17 Feb 2021 18:17:21 +0000
Message-ID: <113406.rc577837774@nixpkgs.nixlore.dev>
In-Reply-To: <113406.rc577752885@nixpkgs.nixlore.dev>
References: <113406@nixpkgs.nixlore.dev> <113406.rc577752885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113406#discussion_r577837774
X-GitHub-Login: fabaff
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

Thanks, add it as a patch.
