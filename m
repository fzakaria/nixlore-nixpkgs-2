From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow fetchipfs to work with gateways
Date: Sun, 26 Jul 2020 02:31:02 +0000
Message-ID: <93662.c663927629@nixpkgs.nixlore.dev>
In-Reply-To: <93662@nixpkgs.nixlore.dev>
References: <93662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93662#issuecomment-663927629
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, I'm having trouble finding a gateway that does `ipfs tar cat` instead of `ipfs cat`. The two are not interchangable.

https://github.com/NixOS/nixpkgs/blob/92a047a6c4d46a222e9c323ea85882d0a7a13af8/pkgs/build-support/fetchipfs/builder.sh#L53

In fact, I can barely find any documentation at all for `ipfs tar`. I assume it's like normal tar files but with better caching features?
