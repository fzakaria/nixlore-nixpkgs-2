From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cfn-lint: future-proof tests for date impurity issues
Date: Thu, 31 Dec 2020 23:34:50 +0000
Message-ID: <108079.rc550706326@nixpkgs.nixlore.dev>
In-Reply-To: <108079.rc550699738@nixpkgs.nixlore.dev>
References: <108079@nixpkgs.nixlore.dev> <108079.rc550699738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108079#discussion_r550706326
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
> @@ -64,8 +65,14 @@ buildPythonPackage rec {
>      "cfnlint.transform"
>    ];
>  
> -  checkInputs = [ pytestCheckHook mock pydot ];

I am not sure if it's possible just to disable the specific test that checks the date -- I think they all might. But I defer to the actual maintainers for that.
