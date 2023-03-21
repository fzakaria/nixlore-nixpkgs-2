From: "benjaminedwardwebb" <benjaminedwardwebb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package dmenu-rs fails to build on NixOS 23.05
Date: Tue, 21 Mar 2023 23:47:00 +0000
Message-ID: <222351.c1478734487@nixpkgs.nixlore.dev>
In-Reply-To: <222351@nixpkgs.nixlore.dev>
References: <222351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222351#issuecomment-1478734487
X-GitHub-Login: benjaminedwardwebb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of the numerous packages that I have installed, this particular package is the only one that couldn't be built on 23.05.

Ouch. I won't lie, that particular phrasing stung my pride a bit.

But I am also not surprised this is the case --  `dmenu-rs` is the first and only package I've added to `nixpkgs`, and the particular XCB dependency related to the build issue in 23.05 required some hacking to get it working initially for 22.11.

You're welcome to keep the issue open and check back some time in the next week. I'll plan to address the issue and will probably post here when it's fixed either way, since I will eventually be using 23.05 as well.

Of course, there really are only very trivial differences between `dmenu-rs` and `dmenu`, so it may not end up mattering to you at the end of the day.
