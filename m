From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlette: fix build
Date: Wed, 10 Feb 2021 20:35:41 +0000
Message-ID: <111079.rc574058163@nixpkgs.nixlore.dev>
In-Reply-To: <111079.rc569893164@nixpkgs.nixlore.dev>
References: <111079@nixpkgs.nixlore.dev> <111079.rc569893164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111079#discussion_r574058163
X-GitHub-Login: fabaff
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

In fact that will be needed for 0.14.2 but not for 0.13.8.
