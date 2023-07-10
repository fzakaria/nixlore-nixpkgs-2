From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypika: init at 0.48.9
Date: Mon, 10 Jul 2023 01:39:40 +0000
Message-ID: <242556.rc1257617766@nixpkgs.nixlore.dev>
In-Reply-To: <242556.patch.f2699a0ae5c7@nixpkgs.nixlore.dev>
References: <242556@nixpkgs.nixlore.dev> <242556.patch.f2699a0ae5c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242556#discussion_r1257617766
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypika/default.nix b/pkgs/development/python-modules/pypika/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    repo = "pypika";
> +    rev = "v${version}";
> +    hash = "sha256-9HKT1xRu23F5ptiKhIgIR8srLIcpDzpowBNuYOhqMU0=";
> +  };
> +
> +  pythonImportsCheck = ["pypika"];
> +
> +  nativeCheckInputs = [

Would you please add `unittestCheckHook` to enable the test?
