From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: game-porting-toolkit
Date: Tue, 13 Jun 2023 06:12:37 +0000
Message-ID: <236414.c1588610652@nixpkgs.nixlore.dev>
In-Reply-To: <236414@nixpkgs.nixlore.dev>
References: <236414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236414#issuecomment-1588610652
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, because it’s a massive code dump, it’s not really clear what Apple has tweaked and was is pulled ahead from upstream Wine. There’s definitely stuff from Wine 8.x though. Honestly, having done work to get Wine building on Darwin, I have very little enthusiasm for getting this stuff to build. I really dislike the way Apple does source dumps out of obligation. On top of that, there’s a clang component too, which isn’t even the direction the Wine project is going.

What people actually want is Apple’s Direct3D implementation. I’m curious whether it will work on upstream Wine, but I haven’t been willing to install the macOS 14 beta to find out, and I’d probably need WoW64 to try any Steam games anyway even if they did happen to work on macOS 13. It’s also very restrictively licensed. You’re not really supposed to be using it to play games. It’s supposed to be for evaluating your own games for porting.

Not that that has stopped anyone from using it so far to play games, but I’m not sure what the limit is on non-free stuff in nixpkgs, and I worry what Apple’s reaction will be once they shift their attention from WWDC.
