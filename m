From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] dockerTools: update cross compilation support of the pullImage function
Date: Wed, 17 Aug 2022 15:00:45 +0000
Message-ID: <186975.c1218129823@nixpkgs.nixlore.dev>
In-Reply-To: <186975@nixpkgs.nixlore.dev>
References: <186975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186975#issuecomment-1218129823
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> cannot be done on `aarch64-darwin` and

Can't find a release where `pkgsCross.x86_64-darwin.stdenv` evaluated, so that does seem pretty broken, but macOS doesn't run containers anyway. We can restrict it to linux afaic.
