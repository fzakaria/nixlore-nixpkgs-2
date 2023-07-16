From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcl: fix #243831
Date: Sun, 16 Jul 2023 19:48:03 +0000
Message-ID: <243838.c1637175710@nixpkgs.nixlore.dev>
In-Reply-To: <243838@nixpkgs.nixlore.dev>
References: <243838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243838#issuecomment-1637175710
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found it easier to use substituteInPlace once, rather than having a patch with @tzdata@ or smth and then a substituteAll on top.

I agree it's easier and the patch is just my preference. If we add a test, then I don't mind keeping this as-is.

> Is there a helpful blog post I could read to learn?

There are some sections on testing in the nixpkgs documentation. I do not have a lot of experience myself, but I think inspiration can be taken from https://nixos.org/manual/nixpkgs/stable/#tester-testVersion.
