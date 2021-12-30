From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohttp-socks: 0.6.0 -> 0.7.1
Date: Thu, 30 Dec 2021 14:41:22 +0000
Message-ID: <152512.rc776753758@nixpkgs.nixlore.dev>
In-Reply-To: <152512.patch.7932e132ffe6@nixpkgs.nixlore.dev>
References: <152512@nixpkgs.nixlore.dev> <152512.patch.7932e132ffe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152512#discussion_r776753758
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
> @@ -73,8 +75,11 @@ buildPythonPackage rec {
>      hypothesis
>      pytest-aiohttp
>      pytest-benchmark
> +    pytestCheckHook

why propagate a hook ? it probably should to to buildInputs.
