From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fuzzyfinder: init at 2.1.0, caerbannog: init at 0.3
Date: Tue, 23 Feb 2021 08:41:36 +0000
Message-ID: <114039.rc580852919@nixpkgs.nixlore.dev>
In-Reply-To: <114039.patch.dd45f0d9ca69@nixpkgs.nixlore.dev>
References: <114039@nixpkgs.nixlore.dev> <114039.patch.dd45f0d9ca69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114039#discussion_r580852919
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fuzzyfinder/default.nix b/pkgs/development/python-modules/fuzzyfinder/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "c56d86f110866becad6690c7518f7036c20831c0f82fc87eba8fdb943132f04b";
> +  };
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];

Please add a pythonImportsCheck.
