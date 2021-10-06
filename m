From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.mypy-zope: init 0.3.2
Date: Wed, 06 Oct 2021 11:38:36 +0000
Message-ID: <140627.c936067532@nixpkgs.nixlore.dev>
In-Reply-To: <140627@nixpkgs.nixlore.dev>
References: <140627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140627#issuecomment-936067532
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yes, I was packaging the new dependencies and got blocked by what looks (possibly) like a `mypy` bug (it wasn't finding the type hint files even though they were installed, might only be searching the first folder in `$PYTHONPATH` or such)
> 
> Is there any upstream report?

Not yet, was trying to make sure this was a `mypy` bug.

> `pyEnv` workaround worked for `hydra-check`.

Yeah, this looks like a valid workaround, at least in terms of getting `mypy` itself and `mypy-zope` to build.

> Realize we are just trying to sort things out. [...] If your PR had anything not included here just point out what it is and we'll fix it. Your contribution here is appreciated and welcomed.

Yes, I do appreciate that and I'm quite happy you picked things up.  I'm just concerned about the update breaking things for other packages that rely on `mypy` and do not use the `pyEnv` workaround; I will try to test that shortly.

I apologise if I came across as slighted or grumpy, it was before my morning coffee and I hadn't yet read the entire PR.  In any case, feel free to add me as co-maintainer on the `types-*` packages if you want the extra help (I had offered @veehaitch)
