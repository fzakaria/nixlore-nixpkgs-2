From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hikari: init at 2.0.0.dev124
Date: Fri, 19 May 2023 06:33:33 +0000
Message-ID: <232557.rc1198596263@nixpkgs.nixlore.dev>
In-Reply-To: <232557.rc1197562558@nixpkgs.nixlore.dev>
References: <232557@nixpkgs.nixlore.dev> <232557.rc1197562558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232557#discussion_r1198596263
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hikari-python/default.nix b/pkgs/development/python-modules/hikari-python/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, pytest-asyncio
> +, mock
> +  # Opts
> +, enableRestServer ? false
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "hikari-python";

Don't worry, nothing broke because it's when changing it you didn't change it to `pkgs.hikari` you changed it to `python3Packages.hikari` before it was `python3Packages.hikari-python`
