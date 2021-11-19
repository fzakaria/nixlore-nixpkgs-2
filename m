From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: YouTube tab crashes in recent Firefox (nixpkgs build only)
Date: Fri, 19 Nov 2021 16:43:17 +0000
Message-ID: <146382.c974231017@nixpkgs.nixlore.dev>
In-Reply-To: <146382@nixpkgs.nixlore.dev>
References: <146382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146382#issuecomment-974231017
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I created a upstream bug 3 days ago, including stack backtrace with symbols. https://bugzilla.mozilla.org/show_bug.cgi?id=1741454

It is mentioned in that bug report that directly opening i.ytimg.com/an_webp/.... links canot reproduce the crash. I actually had the opposite experience. I was able to recreate the crash by directly opening a webp file, although it's not 100% consistent.

I also stumbled across this other URL that crashes firefox, this one is a PNG. If I right-click this URL and "Open in new window" the tab will crash about 50% of the time.
https://i0.wp.com/itsfoss.com/wp-content/uploads/2017/01/Kazam.png?w=384&ssl=1

Curiously, this URL seems unaffected, despite the resulting file being hash-identical.
https://i0.wp.com/itsfoss.com/wp-content/uploads/2017/01/Kazam.png



![image](https://user-images.githubusercontent.com/2379774/142658803-0f0d69c2-7e87-4d84-8baf-2ded91e06ac5.png)
