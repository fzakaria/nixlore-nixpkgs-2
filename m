From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipx: remove from python3Packages
Date: Thu, 03 Aug 2023 04:05:10 +0000
Message-ID: <246699.c1663259494@nixpkgs.nixlore.dev>
In-Reply-To: <246699@nixpkgs.nixlore.dev>
References: <246699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246699#issuecomment-1663259494
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What if I just want to use pipx with a specific version of python?
> 
> `pipx.override { python3 = python39; }` But why would you? Pipx can install packages for most versions of Python 3, regardless of what it's running on.
> 
> > python 3.7+ is required to install pipx. pipx can run binaries from packages with Python 3.3+.

I'm thinking of the `pipx run foo` use case. I believe pipx just use the same python itself runs from for the given package?
