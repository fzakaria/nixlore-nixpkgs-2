From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 28 Nov 2022 16:27:13 +0000
Message-ID: <201859.c1329381711@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1329381711
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, while python27 was patched a lot of python2 libs also have known issues and even by activestate account have no patches available.

We should just drop all Python 2 libraries. Most of the remaining users of Python 2 don't use third party libraries anyway, like I said before, they just use `python2` as a build time dependency.

Also, dropping Python 2 libraries will make people less likely to try to use `python2` during runtime, since it will not be that useful.
