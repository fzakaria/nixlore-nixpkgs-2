From: "Misterio77" <Misterio77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pureref
Date: Tue, 28 Nov 2023 15:36:15 +0000
Message-ID: <250520.c1830104716@nixpkgs.nixlore.dev>
In-Reply-To: <250520@nixpkgs.nixlore.dev>
References: <250520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250520#issuecomment-1830104716
X-GitHub-Login: Misterio77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I remember being told doing something similar in Nix wouldn't be feasible, but I don't remember why, it's been a while. If you want to figure out a way to get this to work feel free to open a PR.

It actually is! You can use a Fixed Output Derivation to do anything (including network access), the only caveat is you have to specify the hash of the resulting files (similarly to fetchurl and friends, they're all FODs in the end). For this usecase, it doesn't have any drawbacks, really. Will see if I can get a PR for it.
