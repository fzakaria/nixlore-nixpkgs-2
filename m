From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pygments: 2.13.0 -> 2.14.0
Date: Wed, 22 Feb 2023 09:46:24 +0000
Message-ID: <208594.rc1114078406@nixpkgs.nixlore.dev>
In-Reply-To: <208594.patch.c3a9358f4216@nixpkgs.nixlore.dev>
References: <208594@nixpkgs.nixlore.dev> <208594.patch.c3a9358f4216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208594#discussion_r1114078406
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -48,6 +48,8 @@ buildPythonPackage rec {
>      typing-extensions
>    ];
>  
> +  doCheck = false; # broken with rich 13.3.0

Please also add why
