From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: disable test_write_to_closed_transport test on 3.8+
Date: Sun, 16 Aug 2020 16:15:01 +0000
Message-ID: <95591.r468076460@nixpkgs.nixlore.dev>
In-Reply-To: <95591@nixpkgs.nixlore.dev>
References: <95591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95591#pullrequestreview-468076460
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/95591
6 packages failed to build:
python37Packages.fastapi python37Packages.qasm2image python37Packages.qiskit python38Packages.fastapi python38Packages.qasm2image python38Packages.qiskit

41 packages built:
cura datasette gns3-gui gns3-server google-music-scripts mtprotoproxy octoprint python37Packages.aiorun python37Packages.asyncpg python37Packages.databases python37Packages.datasette python37Packages.entrance python37Packages.entrance-with-router-features python37Packages.google-music python37Packages.httpx python37Packages.orm python37Packages.pproxy python37Packages.qiskit-ibmq-provider python37Packages.sanic python37Packages.sanic-auth python37Packages.sentry-sdk python37Packages.starlette python37Packages.uvicorn python37Packages.uvloop python38Packages.aiorun python38Packages.asyncpg python38Packages.databases python38Packages.entrance python38Packages.entrance-with-router-features python38Packages.google-music python38Packages.httpx python38Packages.orm python38Packages.pproxy python38Packages.qiskit-ibmq-provider python38Packages.sanic python38Packages.sanic-auth python38Packages.sentry-sdk python38Packages.starlette python38Packages.uvicorn python38Packages.uvloop sourcehut.listssrht
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
