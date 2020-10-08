From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Thu, 08 Oct 2020 10:48:00 +0000
Message-ID: <97407.c705489304@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-705489304
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I tested that a large rpath (~128k) doesn't break x86_64 and changed the workaround to apply only to aarch64 and I tested that ghc8102-binary->ghc901 bootstrap has the same problem, so now I am doing running that bootstrap with the same fix. If that builds successfully I think I'll be ready to open the PR. It's a pretty slow machine, but maybe it will finish tonight, more likely tomorrow..
