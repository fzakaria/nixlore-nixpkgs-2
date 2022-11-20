From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binary cache not reachable, but grub is still updated
Date: Sun, 20 Nov 2022 21:08:41 +0000
Message-ID: <100995.c1321243464@nixpkgs.nixlore.dev>
In-Reply-To: <100995@nixpkgs.nixlore.dev>
References: <100995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100995#issuecomment-1321243464
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Nix tried to fetch the expressions to be evaluated because it thought its cache was out of date, couldn't and then continued with the old cached expressions.

Yes, it says that now explicitly. 

> Couldn't resolve host name (6); retrying in 264 ms
> Couldn't resolve host name (6); retrying in 668 ms
> Couldn't resolve host name (6); retrying in 1319 ms
> Couldn't resolve host name (6); retrying in 2621 ms
> Couldn't resolve host name (6); **using cached version**
