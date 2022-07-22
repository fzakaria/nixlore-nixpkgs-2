From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: document fakeNss, binSh
Date: Fri, 22 Jul 2022 07:37:10 +0000
Message-ID: <174093.c1192277875@nixpkgs.nixlore.dev>
In-Reply-To: <174093@nixpkgs.nixlore.dev>
References: <174093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174093#issuecomment-1192277875
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> I'm not sure I agree - when it comes to evaluation times, the current approach here might be faster.

The module system is fast. What's slowing down NixOS is the vast number of service modules, which we won't be using in docker images. Those will only use a handful of key modules.

> @roberth what do we do with this?

Sorry for taking this long. It dropped off my radar.

See comment to resolve my main issue. Can merge after that.
