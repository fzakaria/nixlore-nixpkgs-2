From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Wed, 06 Oct 2021 10:11:01 +0000
Message-ID: <140627.c935901588@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-935901588
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's a breaking change introduced in 0.900. We'll need to package some additional packages.
> 
> > Mypy now only ships with type stubs for stdlib modules (plus typing_extensions and mypy_extensions). If you use third-party libraries that don’t include stubs or inline type annotations, you can explicitly install stub packages, usually called types-.
> 
> https://mypy-lang.blogspot.com/2021/06/mypy-0900-released.html

Yes, I was packaging the new dependencies and got blocked by what looks (possibly) like a `mypy` bug (it wasn't finding the type hint files even though they were installed, might only be searching the first folder in `$PYTHONPATH` or such) but @SuperSandro2000 closed the PR where I was doing that  >_>'
