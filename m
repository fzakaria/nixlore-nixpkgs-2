From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.black: 19.10b0 -> 20.8b1
Date: Thu, 27 Aug 2020 13:11:34 +0000
Message-ID: <96456.rc478407429@nixpkgs.nixlore.dev>
In-Reply-To: <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
References: <96456@nixpkgs.nixlore.dev> <96456.patch.2743e515a5a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96456#discussion_r478407429
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
> @@ -1,17 +1,17 @@
>  { stdenv, buildPythonPackage, fetchPypi, pythonOlder
> -, attrs, click, toml, appdirs, aiohttp, aiohttp-cors
> +, attrs, click, toml, appdirs, aiohttp, aiohttp-cors, mypy-extensions, typing-extensions

Probably worth sorting these too and having them on separate lines. See comment below. Note that not ALL inputs need sorted, typically just the python ones.
