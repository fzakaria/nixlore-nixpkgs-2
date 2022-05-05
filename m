From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pyinfra: 2.0.1 -> 2.1
Date: Thu, 05 May 2022 06:26:42 +0000
Message-ID: <171530.c1118216568@nixpkgs.nixlore.dev>
In-Reply-To: <171530@nixpkgs.nixlore.dev>
References: <171530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171530#issuecomment-1118216568
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it really preferable to use GitHub as source for packages instead of PyPi?

I switched to GitHub because the source tarball from PyPI didn't contains all files which are required to run the tests. I assume that upstream skipped the fixtures to reduce the size of the tarballs.
