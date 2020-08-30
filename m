From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] emacs: Make gccemacs build on darwin
Date: Sun, 30 Aug 2020 03:13:43 +0000
Message-ID: <94637.c683370358@nixpkgs.nixlore.dev>
In-Reply-To: <94637@nixpkgs.nixlore.dev>
References: <94637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94637#issuecomment-683370358
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not able to test this branch locally on linux as p11-kit tests fail while building emacs. This isn't happening on master for me.

That's curious - I could build this derivation just fine on Ubuntu 18.04. <strike>I am, however, getting a weird test failure in something else that this PR doesn't touch /:</strike> (Update: That was a timing problem in the python pytest suite; installing that derivation in single-core mode got me a functional emacs on my Linux box).
