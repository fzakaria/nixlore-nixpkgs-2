From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.uvicorn: Disable hanging tests on Darwin
Date: Mon, 30 Nov 2020 12:59:44 +0000
Message-ID: <105448.c735770983@nixpkgs.nixlore.dev>
In-Reply-To: <105448@nixpkgs.nixlore.dev>
References: <105448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105448#issuecomment-735770983
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105448` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  23 packages failed to build:

- google-music-scripts
- home-assistant
- octoprint
- python37Packages.PyRMVtransport
- python37Packages.alerta-server
- python37Packages.entrance
- python37Packages.entrance-with-router-features
- python37Packages.google-music
- python37Packages.httpcore
- python37Packages.httpx
- python37Packages.sanic
- python37Packages.sanic-auth
- python37Packages.sentry-sdk
- python38Packages.PyRMVtransport
- python38Packages.alerta-server
- python38Packages.entrance
- python38Packages.entrance-with-router-features
- python38Packages.google-music
- python38Packages.httpcore
- python38Packages.httpx
- python38Packages.sanic
- python38Packages.sanic-auth
- python38Packages.sentry-sdk

  8 packages built:

- datasette (python38Packages.datasette)
- python37Packages.datasette
- python37Packages.fastapi
- python37Packages.starlette
- python37Packages.uvicorn
- python38Packages.fastapi
- python38Packages.starlette
- python38Packages.uvicorn

Tests fail in darwin sandbox for python3.8-httpcore:
```
>               sock.connect(sa)
E               PermissionError: [Errno 1] Operation not permitted
/nix/store/0mabx9absir73mmijrsv0dsyvyya463r-python3-3.8.6/lib/python3.8/socket.py:796: PermissionError 
```
