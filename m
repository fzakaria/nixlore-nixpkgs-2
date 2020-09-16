From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaposix fails to build: required symbol 'socket' not found in any of libc, libsocket
Date: Wed, 16 Sep 2020 06:49:30 +0000
Message-ID: <97535.c693210062@nixpkgs.nixlore.dev>
In-Reply-To: <97535@nixpkgs.nixlore.dev>
References: <97535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97535#issuecomment-693210062
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm able to reproduce it on current `master`, I haven't found solution yet.

Build passes on `staging`, which has newer glibc version.
