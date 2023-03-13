From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncer: 0.19.0->0.19.1
Date: Mon, 13 Mar 2023 06:57:36 +0000
Message-ID: <220533.rc1133507441@nixpkgs.nixlore.dev>
In-Reply-To: <220533.rc1133368974@nixpkgs.nixlore.dev>
References: <220533@nixpkgs.nixlore.dev> <220533.rc1133368974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220533#discussion_r1133507441
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vdirsyncer/default.nix b/pkgs/development/python-modules/vdirsyncer/default.nix
> @@ -1,47 +1,26 @@
> [...]
> -, pytest-subtesthack
> -, setuptools-scm
> -, aiostream
> -, aiohttp-oauthlib
> -, aiohttp
> -, pytest-asyncio
> -, trustme
> -, aioresponses

That makes overriding individual dependency package easier, also makes it clear what packages are used.
