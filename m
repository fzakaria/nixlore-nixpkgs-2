From: "ciferkey" <ciferkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: xivauncher
Date: Tue, 02 May 2023 19:54:53 +0000
Message-ID: <229476.c1532063325@nixpkgs.nixlore.dev>
In-Reply-To: <229476@nixpkgs.nixlore.dev>
References: <229476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229476#issuecomment-1532063325
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking!

The last time I did a `flake update` was [6 days ago](https://github.com/ciferkey/NixOSConfig/blob/master/flake.lock#L81).

It looks like the hash was `sha256-2cKh4O6t1rQ8Ok+v16URynmb0rV7oZPEbXkU0owNLQs=`. I'm also just noticing I have two nixpkgs entries in my lock but I believe the 2nd is the right one. The first has a date of March 30th.

I'll go ahead and try to build those two commits.
