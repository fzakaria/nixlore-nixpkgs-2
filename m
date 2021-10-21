From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dash: 1.21.0 -> 2.0.0
Date: Thu, 21 Oct 2021 21:52:58 +0000
Message-ID: <142324.rc734071245@nixpkgs.nixlore.dev>
In-Reply-To: <142324.rc732654699@nixpkgs.nixlore.dev>
References: <142324@nixpkgs.nixlore.dev> <142324.rc732654699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142324#discussion_r734071245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -12,43 +12,40 @@
> [...]
>    ];
>  
> -  checkPhase = ''
> -    pytest tests/unit/test_{configs,fingerprint,resources}.py \
> -      tests/unit/dash/
> -  '';
> -
> -  pythonImportsCheck = [

If we always add it, it is just easier because we don't need to check if the tests actual import the package without any potential hacks.
