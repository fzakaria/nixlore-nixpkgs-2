From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gidgethub: set format to flit
Date: Tue, 10 May 2022 22:50:13 +0000
Message-ID: <172405.rc869735618@nixpkgs.nixlore.dev>
In-Reply-To: <172405.rc869735209@nixpkgs.nixlore.dev>
References: <172405@nixpkgs.nixlore.dev> <172405.rc869735209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172405#discussion_r869735618
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gidgethub/default.nix b/pkgs/development/python-modules/gidgethub/default.nix
> @@ -2,21 +2,21 @@
> [...]
> +, pytest-asyncio
> +, pytest-tornasync
>  }:
>  
>  buildPythonPackage rec {
>    pname = "gidgethub";
>    version = "5.1.0";
> +  format = "pyproject";

Of course, if this work you should remove `flit` from `propagatedBuildInputs`.
