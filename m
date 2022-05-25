From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3: 3.9 -> 3.10
Date: Wed, 25 May 2022 23:37:42 +0000
Message-ID: <174629.rc882200615@nixpkgs.nixlore.dev>
In-Reply-To: <174629.rc882197131@nixpkgs.nixlore.dev>
References: <174629@nixpkgs.nixlore.dev> <174629.rc882197131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174629#discussion_r882200615
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sanic/default.nix b/pkgs/development/python-modules/sanic/default.nix
> @@ -67,7 +58,6 @@ buildPythonPackage rec {
>      gunicorn
>      pytest-asyncio
>      pytest-benchmark

Will test this tomorrow, I'm also passing `--benchmark-disable`, but we might instead try to disable tests in https://github.com/sanic-org/sanic/blob/main/tests/benchmark/test_route_resolution_benchmark.py.
