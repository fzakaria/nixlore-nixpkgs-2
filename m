From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: fix build
Date: Thu, 04 Feb 2021 02:12:19 +0000
Message-ID: <111079.rc569893164@nixpkgs.nixlore.dev>
In-Reply-To: <111079.patch.2a8bf55892a0@nixpkgs.nixlore.dev>
References: <111079@nixpkgs.nixlore.dev> <111079.patch.2a8bf55892a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111079#discussion_r569893164
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/starlette/default.nix b/pkgs/development/python-modules/starlette/default.nix
> @@ -46,12 +46,15 @@ buildPythonPackage rec {
>    checkInputs = [
>      aiosqlite
>      databases
> +    pytest-asyncio
> +    pytest-cov

Coverage is another thing we don't really need to test in nixpkgs.
