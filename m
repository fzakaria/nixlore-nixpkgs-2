From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semaphore-bot: init at 0.16.0
Date: Tue, 11 Jul 2023 08:58:31 +0000
Message-ID: <242335.rc1259433592@nixpkgs.nixlore.dev>
In-Reply-To: <242335.rc1257393421@nixpkgs.nixlore.dev>
References: <242335@nixpkgs.nixlore.dev> <242335.rc1257393421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242335#discussion_r1259433592
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/semaphore/default.nix b/pkgs/development/python-modules/semaphore/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +, fetchPypi
> +, python-dateutil
> +, attrs
> +, anyio
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "semaphore";

The project and module name is semaphore but I guess they changed it on PyPi because of a naming conflict. Should we rename it anyway?
