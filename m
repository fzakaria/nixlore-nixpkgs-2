From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ejabberd:_23.01_=E2=86=92_23.10?=
Date: Mon, 23 Oct 2023 16:34:11 +0000
Message-ID: <257225.c1775581514@nixpkgs.nixlore.dev>
In-Reply-To: <257225@nixpkgs.nixlore.dev>
References: <257225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257225#issuecomment-1775581514
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You forgot to clear the hash when testing

```
rm: cannot remove 'deps/.git': No such file or directory
```

Seems like that fix was not it, my bad.

I'd love to find the source of the [hash instability](https://github.com/NixOS/nixpkgs/pull/257225#pullrequestreview-1691214378). Any ideas @abbradar @svanderburg?
