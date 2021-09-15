From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: 6.7 -> 6.8
Date: Wed, 15 Sep 2021 21:53:35 +0000
Message-ID: <138063.c920409001@nixpkgs.nixlore.dev>
In-Reply-To: <138063@nixpkgs.nixlore.dev>
References: <138063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138063#issuecomment-920409001
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching to draft. At least `gpm` fails to build docs with `6.8` compared to `6.7`. Will check more failures and will try to address this one.

```
gpm.texinfo:95: bad argument to @headings: single
make[1]: *** [Makefile:53: /build/gpm-1.20.7/doc/gpm.info] Error 1
```

Asked `texinfo` upstream if it's intended: https://lists.gnu.org/archive/html/bug-texinfo/2021-09/msg00011.html
