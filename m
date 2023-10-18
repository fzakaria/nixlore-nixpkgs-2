From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] fontbakery: init at 0.10.40
Date: Wed, 18 Oct 2023 20:27:20 +0000
Message-ID: <228099.rc1364497241@nixpkgs.nixlore.dev>
In-Reply-To: <228099.patch.b863e2cab811@nixpkgs.nixlore.dev>
References: <228099@nixpkgs.nixlore.dev> <228099.patch.b863e2cab811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228099#discussion_r1364497241
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/youseedee/default.nix b/pkgs/development/python-modules/youseedee/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  # Package has no unit tests, also it requires network access so we can't
> +  # try to exercise it in checkPhase.
> +  pythonImportsCheck = [ "youseedee" ];

Same here, `doCheck = false` won't hurt.
