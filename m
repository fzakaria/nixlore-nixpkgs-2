From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibcLocales: locale-archive not reproducible
Date: Sat, 29 Jul 2023 19:14:03 +0000
Message-ID: <245360.c1656842286@nixpkgs.nixlore.dev>
In-Reply-To: <245360@nixpkgs.nixlore.dev>
References: <245360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245360#issuecomment-1656842286
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> according to [this manpage](https://www.man7.org/linux/man-pages/man1/localedef.1.html), "A locale archive is a memory-mapped file which contains all the system-provided locales" - oh great

I am totally unsurprised...  glibc is full of these kinds of things... unnecessary use of advanced OS features without forethought for the grief they might cause.
