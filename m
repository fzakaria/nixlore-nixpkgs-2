From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.trytond: 6.2.6 -> 6.4.0
Date: Sun, 08 May 2022 21:56:57 +0000
Message-ID: <171354.rc867546566@nixpkgs.nixlore.dev>
In-Reply-To: <171354.rc867542491@nixpkgs.nixlore.dev>
References: <171354@nixpkgs.nixlore.dev> <171354.rc867542491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171354#discussion_r867546566
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/passlib/default.nix b/pkgs/development/python-modules/passlib/default.nix
> @@ -15,9 +16,17 @@ buildPythonPackage rec {
>      sha256 = "defd50f72b65c5402ab2c573830a6978e5f202ad0d984793c8dde2c4152ebe04";
>    };
>  
> -  checkInputs = [ nose ];
> -  propagatedBuildInputs = [ bcrypt argon2_cffi ];
> -  propagatedNativeBuildInputs = [ argon2_cffi ];

It's not perfect, but not depending on argon2_cffi at all should also fix cross-compilation.
