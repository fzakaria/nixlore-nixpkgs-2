From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/testing: Fix release.nix tests evaluation
Date: Wed, 12 Oct 2022 15:43:46 +0000
Message-ID: <193485.c1276387920@nixpkgs.nixlore.dev>
In-Reply-To: <193485@nixpkgs.nixlore.dev>
References: <193485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193485#issuecomment-1276387920
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @dhess,

I'm sorry to have broken your code. I've tried hard to keep all the entrypoints to the test suite and test framework working, but I didn't find a satisfactory solution for `testing-python.nix`.
The good news is that we now have an [official, documented, stable entrypoint for vm tests](https://nixos.org/manual/nixos/unstable/index.html#sec-call-nixos-test-outside-nixos).
I'll see if I can come up with an "unsatisfactory" solution to bridge the gap and have a proper deprecation after 22.05 is EOL.
