From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.zeep: 4.0.0 -> 4.1.0
Date: Thu, 19 Aug 2021 08:02:57 +0000
Message-ID: <134667.rc691880365@nixpkgs.nixlore.dev>
In-Reply-To: <134667.rc691636631@nixpkgs.nixlore.dev>
References: <134667@nixpkgs.nixlore.dev> <134667.rc691636631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134667#discussion_r691880365
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/platformdirs/default.nix b/pkgs/development/python-modules/platformdirs/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pytest-mock
> +    pytestCheckHook
> +  ];
> +
> + pythonImportsCheck = [ "platformdirs" ];
> +
> +  meta = with lib; {
> +    description = "PPython module for determining appropriate platform-specific directories";

Thanks
