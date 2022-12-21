From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord's disable breaking updates script breaks if settings.json is invalid
Date: Wed, 21 Dec 2022 02:05:44 +0000
Message-ID: <206106.c1360686366@nixpkgs.nixlore.dev>
In-Reply-To: <206106@nixpkgs.nixlore.dev>
References: <206106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206106#issuecomment-1360686366
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm surprised this is even in tree - I don't think we should be changing program behavior - especially when you're calling it `discord`.

I doubt the majority of the users even knew this was happening outside of those involved in PRs for nixpkgs. This is a matter of convenience like stated in the script that has a trade off causing a degradation in the security of the application - causing users to not update - relying on maintainers to do it.

Please create a separate package for this at the same time when fixing this - call it whatever - just not `discord|discord-canary|discord-ptb`. Or enclose it in an arg that is disabled by default.
