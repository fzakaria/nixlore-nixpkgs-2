From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] python311Packages.dissect: 3.5 -> 3.6
Date: Sun, 28 May 2023 00:52:23 +0000
Message-ID: <234492.rc1208220160@nixpkgs.nixlore.dev>
In-Reply-To: <234492.patch.eba43ed0171f@nixpkgs.nixlore.dev>
References: <234492@nixpkgs.nixlore.dev> <234492.patch.eba43ed0171f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234492#discussion_r1208220160
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastavro/default.nix b/pkgs/development/python-modules/fastavro/default.nix
> @@ -15,44 +15,69 @@
> [...]
> +  disabledTestPaths = lib.optionals isPy38 [
> +    "tests/test_main_cli.py"
> +  ];
>  
> -  pythonImportsCheck = [ "fastavro" ];
> +  pythonImportsCheck = [
> +    "fastavro"
> +  ];

again, please leave as is to minimize polluting the git blame
