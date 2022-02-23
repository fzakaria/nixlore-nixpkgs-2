From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aspell: Build with ncurses
Date: Wed, 23 Feb 2022 17:58:30 +0000
Message-ID: <161212.c1049055874@nixpkgs.nixlore.dev>
In-Reply-To: <161212@nixpkgs.nixlore.dev>
References: <161212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161212#issuecomment-1049055874
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Maybe a simple
> 
> ```
> ldd ${aspell}/bin/aspell|grep -q curses 
> ```
> 
> would be enough?

Yeah, at least that covers the mostly likely way it could break.

I didn't expect that this would be hard, but turns out it is.
