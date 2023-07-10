From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pypika: init at 0.48.9
Date: Mon, 10 Jul 2023 02:08:08 +0000
Message-ID: <242556.rc1257644609@nixpkgs.nixlore.dev>
In-Reply-To: <242556.rc1257617766@nixpkgs.nixlore.dev>
References: <242556@nixpkgs.nixlore.dev> <242556.rc1257617766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242556#discussion_r1257644609
X-GitHub-Login: blaggacao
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

Ok, in this case [we have `import unittest`](https://github.com/kayak/pypika/blob/master/pypika/tests/test_aggregate.py#L1).  So that was the right choice, then.

Thx for the help!
