From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.hahomematic: 1.8.4 -> 1.8.5
Date: Mon, 06 Jun 2022 20:28:44 +0000
Message-ID: <176620.rc890531008@nixpkgs.nixlore.dev>
In-Reply-To: <176620.patch.1a602dda6331@nixpkgs.nixlore.dev>
References: <176620@nixpkgs.nixlore.dev> <176620.patch.1a602dda6331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176620#discussion_r890531008
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
> @@ -14,7 +14,7 @@
>  
>  buildPythonPackage rec {
>    pname = "hahomematic";
> -  version = "1.8.4";
> +  version = "1.8.5";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.9";

https://github.com/danielperna84/hahomematic/blob/devel/setup.cfg#L31
