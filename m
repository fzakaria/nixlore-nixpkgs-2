From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semaphore-bot: init at 0.16.0
Date: Sun, 09 Jul 2023 01:09:31 +0000
Message-ID: <242335.rc1257393421@nixpkgs.nixlore.dev>
In-Reply-To: <242335@nixpkgs.nixlore.dev>
References: <242335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242335#discussion_r1257393421
X-GitHub-Login: natsukium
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

Should pname be the same as Pypi?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#contributing-guidelines-contributing-guidelines
