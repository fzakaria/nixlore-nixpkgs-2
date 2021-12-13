From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python2Packages.pyjwt: init at 1.7.1
Date: Mon, 13 Dec 2021 15:03:58 +0000
Message-ID: <150503.rc767840236@nixpkgs.nixlore.dev>
In-Reply-To: <150503.patch.1dcfda83339b@nixpkgs.nixlore.dev>
References: <150503@nixpkgs.nixlore.dev> <150503.patch.1dcfda83339b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150503#discussion_r767840236
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyjwt/1.nix b/pkgs/development/python-modules/pyjwt/1.nix
> @@ -0,0 +1,44 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  disabledTests = [
> +    "test_ec_verify_should_return_false_if_signature_invalid"

I find this quite scary tbh.
