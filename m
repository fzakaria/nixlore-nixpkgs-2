From: "steinybot" <steinybot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Wed, 26 Jan 2022 07:45:29 +0000
Message-ID: <149791.c1021944061@nixpkgs.nixlore.dev>
In-Reply-To: <149791@nixpkgs.nixlore.dev>
References: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791#issuecomment-1021944061
X-GitHub-Login: steinybot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So does this mean that it is not using the default from https://github.com/NixOS/nix/blob/master/src/libexpr/eval.cc#L2264 when `NIX_PATH` is not set? Or is it `restrictEval` and/or `pureEval` causing the default to be empty?

I'm completely new to Nix and this threw me off a bit. I ended up setting `NIX_PATH` to the same as the default ought to be when it is not set. Seems like this is ought to be unnecessary.
