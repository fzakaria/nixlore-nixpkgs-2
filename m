From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages: update many web3 packages
Date: Tue, 27 Jun 2023 13:23:39 +0000
Message-ID: <240007.rc1243734542@nixpkgs.nixlore.dev>
In-Reply-To: <240007.rc1243727075@nixpkgs.nixlore.dev>
References: <240007@nixpkgs.nixlore.dev> <240007.rc1243727075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240007#discussion_r1243734542
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eth-utils/default.nix b/pkgs/development/python-modules/eth-utils/default.nix
> @@ -35,6 +35,9 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ] ++ eth-hash.optional-dependencies.pycryptodome;
>  
> +  # Skip Python tests due to mypy related test failure

I can check, the least elegant way could be simply deleting those tests.
