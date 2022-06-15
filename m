From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Wed, 15 Jun 2022 02:40:36 +0000
Message-ID: <173794.c1155919279@nixpkgs.nixlore.dev>
In-Reply-To: <173794@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#issuecomment-1155919279
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should add a wrapper or set an env to fix this for everyone.

It's not that easy unfortunately as a lot of different KDE components exhibit this problem with a stale ~/.cache/something/qmlcache directory. I'll open a separate issue for this.
