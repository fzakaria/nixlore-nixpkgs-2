From: "Steinhagen" <Steinhagen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.zephyr-python-api: init at 0.0.3
Date: Sat, 26 Aug 2023 19:29:36 +0000
Message-ID: <244551.rc1306556824@nixpkgs.nixlore.dev>
In-Reply-To: <244551.rc1290287610@nixpkgs.nixlore.dev>
References: <244551@nixpkgs.nixlore.dev> <244551.rc1290287610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244551#discussion_r1306556824
X-GitHub-Login: Steinhagen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zephyr-python-api/default.nix b/pkgs/development/python-modules/zephyr-python-api/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    requests
> +  ];
> +
> +  nativeBuildInputs = [ setuptools ];
> +

There is no need to add pytestCheckHook. The archive doesn't pack any test. doCheck = false was added instead.
