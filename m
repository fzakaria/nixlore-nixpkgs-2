From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiohttp-socks: 0.6.0 -> 0.7.1
Date: Thu, 30 Dec 2021 17:34:51 +0000
Message-ID: <152512.rc776814779@nixpkgs.nixlore.dev>
In-Reply-To: <152512.rc776753758@nixpkgs.nixlore.dev>
References: <152512@nixpkgs.nixlore.dev> <152512.rc776753758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152512#discussion_r776814779
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
> @@ -73,8 +75,11 @@ buildPythonPackage rec {
>      hypothesis
>      pytest-aiohttp
>      pytest-benchmark
> +    pytestCheckHook

I think this is just unfortunate truncation by github. The hook is correctly located in checkInputs
