From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.quantum-gateway: init at 0.0.6
Date: Wed, 08 Dec 2021 10:11:09 +0000
Message-ID: <148506.rc764723480@nixpkgs.nixlore.dev>
In-Reply-To: <148506.rc762248898@nixpkgs.nixlore.dev>
References: <148506@nixpkgs.nixlore.dev> <148506.rc762248898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148506#discussion_r764723480
X-GitHub-Login: fabaff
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

The issue is that upstream is using their own approach to gather the tests after the checks are invoked. At first glance it's not possible to disable failing tests.
