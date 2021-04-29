From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Thu, 29 Apr 2021 16:58:42 +0000
Message-ID: <121151.rc623232325@nixpkgs.nixlore.dev>
In-Reply-To: <121151.patch.8a6ad02d4693@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev> <121151.patch.8a6ad02d4693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#discussion_r623232325
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deltachat/default.nix b/pkgs/development/python-modules/deltachat/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +, pytestCheckHook
> +, requests
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "deltachat";
> +  inherit (libdeltachat) version src;
> +  sourceRoot = "${src.name}/python";

@link2xt Is it a problem that this gives version 1.52.0, which has not been released on PyPI?
