From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.quantum-gateway: init at 0.0.6
Date: Fri, 03 Dec 2021 20:56:58 +0000
Message-ID: <148506.rc762248898@nixpkgs.nixlore.dev>
In-Reply-To: <148506.patch.fd090a2559aa@nixpkgs.nixlore.dev>
References: <148506@nixpkgs.nixlore.dev> <148506.patch.fd090a2559aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148506#discussion_r762248898
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esprima/default.nix b/pkgs/development/python-modules/esprima/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "test/__main__.py::TestEsprima"
> +  ];

this seems like it will limit the test cases to a few or one, seems very restricted
