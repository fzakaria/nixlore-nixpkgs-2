From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.6.1 -> 1.7
Date: Thu, 06 Jan 2022 15:40:37 +0000
Message-ID: <151902.r845744253@nixpkgs.nixlore.dev>
In-Reply-To: <151902@nixpkgs.nixlore.dev>
References: <151902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151902#pullrequestreview-845744253
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the reasoning behind this? (package option)

https://github.com/NixOS/nixpkgs/issues/50476 (it wasn't necessary so far) but it seems like I forgot about the last update: https://github.com/NixOS/nixpkgs/issues/50476#issuecomment-637841528

So I guess it could make sense to add such an option now (too choose between Sway 1.6 and 1.7 - apart from that there's probably little use for it as overlays can already be used as an alternative and AFAIK there are no relevant Sway alternatives/forks).

> Yeah, I fully understand the sentiment of the wlroots people to not want to do such a workaround, but but it leaves us in a difficult situation downstream.

Yes, unfortunately. Regarding Chromium: I tested the fixes with M98 (https://github.com/NixOS/nixpkgs/pull/153633) and it worked but I got a few other errors that broke hardware acceleration (but I need to check if that's a regression or not as I haven't used Chromium on that system for quite a while...).
