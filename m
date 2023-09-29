From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oil: 0.17.0 -> 0.18.0
Date: Fri, 29 Sep 2023 18:25:16 +0000
Message-ID: <255073.c1741317623@nixpkgs.nixlore.dev>
In-Reply-To: <255073@nixpkgs.nixlore.dev>
References: <255073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255073#issuecomment-1741317623
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oils author here -- since this is still the Python tarball, I think it's OK to keep things the same

Note from the release page: https://www.oilshell.org/release/0.18.0/

- the Python tarball is called `oil-$VERSION`, and in the long term it will go away
- the C++ tarball is called `oils-for-unix-$VERSION`, and  should be packaged separately

---

What is the idea behind `mainProgram` ?

The best analogy is busybox -- there is no main program really.  Or the main program is not the useful one.

There are multiple main programs, the two primary ones being:

- osh
- ysh
