From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: testVersion: automatically detect package
Date: Sat, 10 Sep 2022 15:14:43 +0000
Message-ID: <190577.c1242750503@nixpkgs.nixlore.dev>
In-Reply-To: <190577@nixpkgs.nixlore.dev>
References: <190577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190577#issuecomment-1242750503
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the response.

> because the expression `testers.testVersion {}` has no reference to the package.

When thinking naively without knowing anything about Nix internals, i think Nix can be able to know for which package a test is when you run them with `nix build .#vapoursynth.tests.version`. Also, the code is in the same file and even code block as the package. I think it should be possible somehow technically, but maybe not with the current architecture.

The architecture should enable us to write readable, elegant and short code and not limit us in that goal.
