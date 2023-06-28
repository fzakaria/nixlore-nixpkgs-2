From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R2modman cant launch steam games
Date: Wed, 28 Jun 2023 21:20:01 +0000
Message-ID: <240369.c1612119637@nixpkgs.nixlore.dev>
In-Reply-To: <240369@nixpkgs.nixlore.dev>
References: <240369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240369#issuecomment-1612119637
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly I'm not too sure either. One downside of using `steam-run` as part of r2modman is that it makes the package depend on a non-free derivation, but that's not too big of a deal. 

Is there a way to have the steam runner in `~/.steam/steam` use the steam fhs env? That seems like what r2modman is trying to run. However, this doesn't solve the issue of non-steam games.

What exactly is the best user experience for those running non-steam games? I think using a FHS env is the only way to get those games to run. Ideally I wouldn't like to maintain a FHS environment specifically for r2modman as well, could we borrow the steam FHS env? I think if we're able to, simply using the steam FHS is the best solution.
