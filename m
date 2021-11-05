From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sanic: 21.3.4 -> 21.9.1, sanic-routing: 0.6.2 -> 0.7.2
Date: Fri, 05 Nov 2021 00:47:22 +0000
Message-ID: <144672.c961543125@nixpkgs.nixlore.dev>
In-Reply-To: <144672@nixpkgs.nixlore.dev>
References: <144672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144672#issuecomment-961543125
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The other sanic tests that fail on macos, for me at least, are due to attempting to build the python 3.8 and 3.9 versions at the same time, and with the lack of functioning sandboxing on darwin, compete for the same local port.

Makes sense. I will just disable the failing tests on macOS them.
