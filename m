From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 251.5 -> 251.7
Date: Sat, 05 Nov 2022 07:32:26 +0000
Message-ID: <199618.c1304431974@nixpkgs.nixlore.dev>
In-Reply-To: <199618@nixpkgs.nixlore.dev>
References: <199618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199618#issuecomment-1304431974
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'd prefer 252, but depending on the work required, 251 is also fine.
> 
> happy to give that a try. I've just rebased patches and currently building to check but ofborg will probably beat my slow computer to it.

Sorry for the double work, but 252 is something that'd need to wait a bit until the 22.11 branch-off has happened. 251.x is just a new point release, and something that should be easier to land. I'd propose dropping the 252 bump from this PR, and leaving it for a later one.
