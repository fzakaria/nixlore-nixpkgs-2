From: "kfollesdal" <kfollesdal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dash: 1.21.0 -> 2.0.0
Date: Wed, 20 Oct 2021 11:08:58 +0000
Message-ID: <142324.rc732661846@nixpkgs.nixlore.dev>
In-Reply-To: <142324.rc732654699@nixpkgs.nixlore.dev>
References: <142324@nixpkgs.nixlore.dev> <142324.rc732654699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142324#discussion_r732661846
X-GitHub-Login: kfollesdal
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

Thanks, is now added back in. 

I was think that we did not need `pythonImportsCheck` when we run the tests in src, since `dash` then is imported.
