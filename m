From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pypy: cleanup install layout, fix sysconfig paths
Date: Wed, 28 Jun 2023 14:23:53 +0000
Message-ID: <240301.c1611511040@nixpkgs.nixlore.dev>
In-Reply-To: <240301@nixpkgs.nixlore.dev>
References: <240301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240301#issuecomment-1611511040
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked again with the new changes, now `pypy3` and `pypy3Packages.setuptools` build fine. A `nix-shell -p 'pypy3.withPackages (ps: with ps; [setuptools])'` also works and `import setuptools` resolves correctly.
