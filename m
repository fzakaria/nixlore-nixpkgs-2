From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.httpcore: 0.12.3 -> 0.13.0
Date: Tue, 04 May 2021 17:39:52 +0000
Message-ID: <120119.c832121396@nixpkgs.nixlore.dev>
In-Reply-To: <120119@nixpkgs.nixlore.dev>
References: <120119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120119#issuecomment-832121396
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks the PyRMVTransport tests. I've reported this in the already open issue for `httpx==0.18.0` support.

https://github.com/Colin-b/pytest_httpx/issues/40

Required for home-assistant v2021.5.x, maybe. Let's wait and see.

Ultimately an issue with PyRMVTransport, so I contacted the maintainer.
