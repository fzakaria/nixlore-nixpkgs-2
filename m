From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pylev: 1.3.0 -> 1.4.0
Date: Tue, 13 Jul 2021 23:53:21 +0000
Message-ID: <130136.rc669184709@nixpkgs.nixlore.dev>
In-Reply-To: <130136.rc669163835@nixpkgs.nixlore.dev>
References: <130136@nixpkgs.nixlore.dev> <130136.rc669163835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130136#discussion_r669184709
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylev/default.nix b/pkgs/development/python-modules/pylev/default.nix
> @@ -1,23 +1,36 @@
> [...]
> +  pytestFlagsArray = [ "tests.py" ];
> +
> +  disabledTests = [
> +    # Fixture not present
> +    "test_fn"
> +  ];
> +
> +  pythonImportsCheck = [ "pylev" ];

that has checkInputs which could mean something is missing from the normal package.
