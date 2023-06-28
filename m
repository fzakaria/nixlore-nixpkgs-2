From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: cleanup install layout, fix sysconfig paths
Date: Wed, 28 Jun 2023 13:57:51 +0000
Message-ID: <240301.c1611464990@nixpkgs.nixlore.dev>
In-Reply-To: <240301@nixpkgs.nixlore.dev>
References: <240301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240301#issuecomment-1611464990
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picking this together with #240300 on top of `nixos-unstable` builds fine, but building `pypy3Packages.setuptools` fails with `error: invalid command 'bdist_wheel'`.
