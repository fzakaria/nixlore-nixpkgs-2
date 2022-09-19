From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifcfg: init at 0.23
Date: Mon, 19 Sep 2022 07:54:41 +0000
Message-ID: <164515.rc973958383@nixpkgs.nixlore.dev>
In-Reply-To: <164515.rc962718984@nixpkgs.nixlore.dev>
References: <164515@nixpkgs.nixlore.dev> <164515.rc962718984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164515#discussion_r973958383
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ifcfg/default.nix b/pkgs/development/python-modules/ifcfg/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, fetchPypi
> +, buildPythonApplication
> +, iproute2
> +}:
> +
> +buildPythonApplication rec{
> +  pname = "ifcfg";
> +  version = "0.22";

Please update version in PR and commit title :)
