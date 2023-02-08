From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pythonPackages.promnesia: init at 1.1.20230129
Date: Wed, 08 Feb 2023 13:06:21 +0000
Message-ID: <215228.rc1100110414@nixpkgs.nixlore.dev>
In-Reply-To: <215228.rc1099565440@nixpkgs.nixlore.dev>
References: <215228@nixpkgs.nixlore.dev> <215228.rc1099565440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215228#discussion_r1100110414
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/promnesia/default.nix b/pkgs/development/python-modules/promnesia/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +, uvicorn
> +, uvloop
> +, watchfiles
> +, websockets
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "promnesia";

It's both as far as I can tell - not sure how that changes the rules (if at all).. There is the command `promnesia`, but the configuration uses it as a library: https://github.com/karlicoss/promnesia/blob/master/src/promnesia/misc/config_example.py

Maybe it's both?
