From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libdeltachat: init at 1.54.0
Date: Fri, 30 Apr 2021 08:39:11 +0000
Message-ID: <121151.rc623712882@nixpkgs.nixlore.dev>
In-Reply-To: <121151.rc623232325@nixpkgs.nixlore.dev>
References: <121151@nixpkgs.nixlore.dev> <121151.rc623232325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121151#discussion_r623712882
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

And will that actual release receive a new version? How can I tell release candidates and actual releases apart?
