From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dependency-injector: 4.40.0 -> 4.41.0
Date: Fri, 23 Dec 2022 20:07:55 +0000
Message-ID: <207168.rc1056630812@nixpkgs.nixlore.dev>
In-Reply-To: <207168.patch.a389d498603d@nixpkgs.nixlore.dev>
References: <207168@nixpkgs.nixlore.dev> <207168.patch.a389d498603d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207168#discussion_r1056630812
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dependency-injector/default.nix b/pkgs/development/python-modules/dependency-injector/default.nix
> @@ -72,6 +73,10 @@ buildPythonPackage rec {
>      "tests/unit/wiring/test_*_py36.py"
>    ];
>  
> +  passthru.updateScript = nix-update-script {
> +    attrPath = "python3Packages.dependency-injector";
> +  };
> +

Python modules are usually updated with `nix-update`.
