From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.parfive: switch to pytestCheckHook
Date: Fri, 05 Nov 2021 23:01:20 +0000
Message-ID: <144809.rc744017805@nixpkgs.nixlore.dev>
In-Reply-To: <144809.patch.2f5a4daf0c83@nixpkgs.nixlore.dev>
References: <144809@nixpkgs.nixlore.dev> <144809.patch.2f5a4daf0c83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144809#discussion_r744017805
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parfive/default.nix b/pkgs/development/python-modules/parfive/default.nix
> @@ -31,28 +31,28 @@ buildPythonPackage rec {
> [...]
> -
>    checkInputs = [
>      aiofiles
> -    pytest-asyncio
> +    pytestCheckHook
>      pytest-localserver
>      pytest-socket
>      pytestCheckHook

Duplicated.
