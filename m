From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Python updates 2022-02-15
Date: Wed, 16 Feb 2022 10:24:38 +0000
Message-ID: <160067.rc807769254@nixpkgs.nixlore.dev>
In-Reply-To: <160067.patch.4ecb548a6b73@nixpkgs.nixlore.dev>
References: <160067@nixpkgs.nixlore.dev> <160067.patch.4ecb548a6b73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160067#discussion_r807769254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parameterizedtestcase/default.nix b/pkgs/development/python-modules/parameterizedtestcase/default.nix
> @@ -27,5 +27,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/msabramo/python_unittest_parameterized_test_case";
>      license = licenses.mit;
>      maintainers = with maintainers; [ dotlambda ];
> +    broken = python.isPy3k; # uses use_2to3

Since python2 moved out this would be never false. Why not delete it?
