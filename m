From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.cirq-core: 0.11.0 -> 0.12.0
Date: Sun, 19 Sep 2021 21:55:14 +0000
Message-ID: <138502.rc711808840@nixpkgs.nixlore.dev>
In-Reply-To: <138502.patch.74132a11cca7@nixpkgs.nixlore.dev>
References: <138502@nixpkgs.nixlore.dev> <138502.patch.74132a11cca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138502#discussion_r711808840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cirq-web/default.nix b/pkgs/development/python-modules/cirq-web/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  ];
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  # cirq's importlib hook doesn't work here
> +  #pythonImportsCheck = [ "cirq_web" ];

Why?
