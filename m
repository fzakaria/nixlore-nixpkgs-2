From: "sengaya" <sengaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ansible-lint: 4.2.0 -> 4.3.5
Date: Mon, 19 Oct 2020 12:24:07 +0000
Message-ID: <101021.c712120466@nixpkgs.nixlore.dev>
In-Reply-To: <101021@nixpkgs.nixlore.dev>
References: <101021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101021#issuecomment-712120466
X-GitHub-Login: sengaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for the PR. Unfortunately a build on MacOS fails at the moment for me. For some reason the dependency `cairo` does not build. Seems unrelated to your PR though. I need to dig deeper.

For the record, this is the error:
```
./cairo-mutex-impl-private.h:262:3: error: "XXX: No mutex implementation found.  Cairo will not work with multiple threads.  Define CAIRO_NO_MUTEX to 1 to acknowledge and accept this limitation and compile cairo without thread-safety support."
```
