From: "tuxinaut" <tuxinaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: 2.2.40 -> 2.3.4
Date: Thu, 04 Nov 2021 08:24:42 +0000
Message-ID: <143689.rc742619617@nixpkgs.nixlore.dev>
In-Reply-To: <143689.rc741770298@nixpkgs.nixlore.dev>
References: <143689@nixpkgs.nixlore.dev> <143689.rc741770298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143689#discussion_r742619617
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -94,7 +79,7 @@ with py.pkgs; buildPythonApplication rec {
>      # https://github.com/NixOS/nixpkgs/issues/16144#issuecomment-225422439
>      export HOME=$TMP
>  
> -    AWS_TEST_COMMAND=$out/bin/aws python scripts/ci/run-tests
> +    # AWS_TEST_COMMAND=$out/bin/aws python scripts/ci/run-tests

So as you suggested I removed the whole line and thus the tests!
