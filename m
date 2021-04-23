From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3packages.pyotgw: unstable-2021-03-25
Date: Fri, 23 Apr 2021 07:11:04 +0000
Message-ID: <120278.rc618990384@nixpkgs.nixlore.dev>
In-Reply-To: <120278.rc618825215@nixpkgs.nixlore.dev>
References: <120278@nixpkgs.nixlore.dev> <120278.rc618825215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120278#discussion_r618990384
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyotgw/default.nix b/pkgs/development/python-modules/pyotgw/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +, pytest-asyncio
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pyotgw";
> +  version = "unstable-2021-03-25";

The tests were added after 1.1b1.
