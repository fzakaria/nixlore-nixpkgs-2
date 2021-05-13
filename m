From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.behave: disable tests
Date: Thu, 13 May 2021 17:51:21 +0000
Message-ID: <122577.rc631992763@nixpkgs.nixlore.dev>
In-Reply-To: <122577.patch.e34fbefba356@nixpkgs.nixlore.dev>
References: <122577@nixpkgs.nixlore.dev> <122577.patch.e34fbefba356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122577#discussion_r631992763
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/behave/default.nix b/pkgs/development/python-modules/behave/default.nix
> @@ -17,6 +17,10 @@ buildPythonApplication rec {
>    };
>  
>    checkInputs = [ pytestCheckHook mock pathpy pyhamcrest pytest-html ];
> +  doCheck = false;

please also include a comment as to why tests need to be disabled
