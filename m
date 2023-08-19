From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.aiomysql: fix build dependency constraints
Date: Sat, 19 Aug 2023 16:44:05 +0000
Message-ID: <250206.c1685042380@nixpkgs.nixlore.dev>
In-Reply-To: <250206@nixpkgs.nixlore.dev>
References: <250206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250206#issuecomment-1685042380
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unclear when a release will be made, and I need something like that for the work in https://github.com/NixOS/nixpkgs/issues/247287, because building a package with [`build`](https://pypa-build.readthedocs.io/en/latest/) validates build dependency constraints. At the moment, the failing constraint is that setuptools-scm in nixpkgs is too recent.
