From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.redshift-connector: init at 2.0.910
Date: Sat, 28 Jan 2023 20:00:04 +0000
Message-ID: <213053.rc1089803074@nixpkgs.nixlore.dev>
In-Reply-To: <213053.rc1089802213@nixpkgs.nixlore.dev>
References: <213053@nixpkgs.nixlore.dev> <213053.rc1089802213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213053#discussion_r1089803074
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/redshift-connector/default.nix b/pkgs/development/python-modules/redshift-connector/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytest-mock
> +    pytestCheckHook
> +  ];
> +
> +  # integration tests require a Redshift cluster
> +  pytestFlagsArray = [ "test/unit" ];

ahh thank you, that would've taken me a long time to figure out. Added.
