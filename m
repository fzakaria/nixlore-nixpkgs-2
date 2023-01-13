From: "rodrgz" <rodrgz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tidalapi: init at 0.7.0
Date: Fri, 13 Jan 2023 20:57:12 +0000
Message-ID: <210219.rc1070039819@nixpkgs.nixlore.dev>
In-Reply-To: <210219.rc1069888468@nixpkgs.nixlore.dev>
References: <210219@nixpkgs.nixlore.dev> <210219.rc1069888468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210219#discussion_r1070039819
X-GitHub-Login: rodrgz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, python-dateutil
> +, requests
> +, ffmpeg-python
> +, keyring
> +, pillow
> +, pytest

I tried to use it, but the tests failed because they try to connect to the internet, which is forbidden in the sandbox.
