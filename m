From: "KGB33" <KGB33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] router: 1.19.0 -> 1.30.1
Date: Wed, 27 Sep 2023 15:45:47 +0000
Message-ID: <257553.c1737657336@nixpkgs.nixlore.dev>
In-Reply-To: <257553@nixpkgs.nixlore.dev>
References: <257553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257553#issuecomment-1737657336
X-GitHub-Login: KGB33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Updated librusty_v8 (0.60.1 -> 0.74.3) to match the version in router's Cargo.lock.
> 
> This would be good to have in the commit message as well.

I think excluding the `librusty` update from the commit message is much more clear. Its a transitive dependency of `router` - not a standalone package.
