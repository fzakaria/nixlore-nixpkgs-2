From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pygments: 2.13.0 -> 2.14.0
Date: Wed, 22 Feb 2023 17:45:06 +0000
Message-ID: <208594.rc1114712671@nixpkgs.nixlore.dev>
In-Reply-To: <208594.rc1114078406@nixpkgs.nixlore.dev>
References: <208594@nixpkgs.nixlore.dev> <208594.rc1114078406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208594#discussion_r1114712671
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual/default.nix b/pkgs/development/python-modules/textual/default.nix
> @@ -48,6 +48,8 @@ buildPythonPackage rec {
>      typing-extensions
>    ];
>  
> +  doCheck = false; # broken with rich 13.3.0

I've updated textual instead (which required a markdown-it-py update), now tests pass.
