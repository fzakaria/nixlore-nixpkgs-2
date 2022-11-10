From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.autopep8: replace toml with tomli
Date: Thu, 10 Nov 2022 21:41:03 +0000
Message-ID: <200578.c1310939277@nixpkgs.nixlore.dev>
In-Reply-To: <200578@nixpkgs.nixlore.dev>
References: <200578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200578#issuecomment-1310939277
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `setuptools_scm[toml]` extra seems rather pointless. Instead it propagates `tomli` unconditionally. Will be `<3.11` in the next update.

https://github.com/pypa/setuptools_scm/blob/69e257a04db2bd8c8942546141acb700eccf4235/setup.py#L53-L55
