From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dependency-injector: 4.40.0 -> 4.41.0
Date: Sat, 24 Dec 2022 10:36:57 +0000
Message-ID: <207168.rc1056793248@nixpkgs.nixlore.dev>
In-Reply-To: <207168.rc1056630812@nixpkgs.nixlore.dev>
References: <207168@nixpkgs.nixlore.dev> <207168.rc1056630812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207168#discussion_r1056793248
X-GitHub-Login: Gerschtli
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

You are right, somehow I thought to have tested that it didn't work out-of-the-box. But that was an error, removed it. Thanks :)
