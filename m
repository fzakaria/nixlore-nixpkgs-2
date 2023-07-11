From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.semaphore-bot: init at 0.16.0
Date: Tue, 11 Jul 2023 09:19:42 +0000
Message-ID: <242335.rc1259459193@nixpkgs.nixlore.dev>
In-Reply-To: <242335.rc1257393421@nixpkgs.nixlore.dev>
References: <242335@nixpkgs.nixlore.dev> <242335.rc1257393421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242335#discussion_r1259459193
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

Although it has not been updated and will not be in the future, there is a package called semaphore in PyPI.
It is a common word, so I think it is helpful to use `semaphore-bot` to avoid confusion.
