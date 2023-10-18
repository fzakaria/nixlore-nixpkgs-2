From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:34:22 +0000
Message-ID: <228099.rc1364504416@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.e54958590fb6@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.e54958590fb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364504416
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stringbrewer/default.nix b/pkgs/development/python-modules/stringbrewer/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    sre-yield
> +  ];
> +  nativeBuildInputs = [
> +    pythonImportsCheckHook
> +  ];
> +
> +  # Package has no tests
> +  doCheck = false;

That's how you do it :) :+1:.
