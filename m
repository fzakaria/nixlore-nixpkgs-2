From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap linux mixes crt1 from bootstrap libc and libc.so.6 from new libc, sometimes fails linking
Date: Fri, 11 Feb 2022 23:28:06 +0000
Message-ID: <158042.c1036758251@nixpkgs.nixlore.dev>
In-Reply-To: <158042@nixpkgs.nixlore.dev>
References: <158042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158042#issuecomment-1036758251
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fixed ordering with proposed #158047. It does not fix glibc-2.35 yet, but I think it's an improvement.

Found the minor bug in my `glibc-2.35` update. With v2 the fix is enough to get `nixpkgs` bootstrapped with https://github.com/NixOS/nixpkgs/pull/158047.
