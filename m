From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Mon, 26 Dec 2022 01:49:09 +0000
Message-ID: <206951.c1364800881@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1364800881
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq: My guess is that one of the `system` options might be changing on each build, which is causing `darwin.builder` to be rebuilt

However, I tried to reproduce locally by making trivial changes to `nixpkgs` and I don't get any changes to the `.#darwin.builder` derivation.  Is there some way I can locally reproduce the difference that ofborg is seeing?

Either way, I'd also be fine with temporarily disabling `darwin.builder` until the problem can be resolved.
