From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aspell: Build with ncurses
Date: Wed, 23 Feb 2022 15:04:41 +0000
Message-ID: <161212.c1048878553@nixpkgs.nixlore.dev>
In-Reply-To: <161212@nixpkgs.nixlore.dev>
References: <161212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161212#issuecomment-1048878553
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With dependency autodiscovery and no regression test, this fix is fragile.
Could you write a simple test derivation in `passthru.tests`?
