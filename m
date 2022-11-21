From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.robotframework-seleniumlibrary: fix build
Date: Mon, 21 Nov 2022 01:38:51 +0000
Message-ID: <202104.rc1027409998@nixpkgs.nixlore.dev>
In-Reply-To: <202104.rc1027392391@nixpkgs.nixlore.dev>
References: <202104@nixpkgs.nixlore.dev> <202104.rc1027392391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202104#discussion_r1027409998
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-pythonlibcore/default.nix b/pkgs/development/python-modules/robotframework-pythonlibcore/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  preCheck = ''
> +    export PYTHONPATH="atest:utest/helpers:$PYTHONPATH"
> +  '';
> +
> +  pythonImportsCheck = [ "robotlibcore" ];
> +
> +  meta = {
> +    description = "Tools to ease creating larger test libraries for Robot Framework using Python";

That's not a changelog.
