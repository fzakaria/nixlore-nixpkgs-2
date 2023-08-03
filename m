From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipx: remove from python3Packages
Date: Thu, 03 Aug 2023 02:32:24 +0000
Message-ID: <246699.c1663207228@nixpkgs.nixlore.dev>
In-Reply-To: <246699@nixpkgs.nixlore.dev>
References: <246699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246699#issuecomment-1663207228
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What if I just want to use pipx with a specific version of python?

`pipx.override { python3 = python39; }`
But why would you? Pipx can install packages for most versions of Python 3, regardless of what it's running on.

> python 3.7+ is required to install pipx. pipx can run binaries from packages with Python 3.3+.
