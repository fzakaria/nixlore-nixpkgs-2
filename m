From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Fri, 21 Jan 2022 19:51:00 +0000
Message-ID: <150491.c1018812272@nixpkgs.nixlore.dev>
In-Reply-To: <150491@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#issuecomment-1018812272
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the nit, but that's a bit of a strong word for a volunteer effort.

It was meant to be a statement of fact: https://nixos.github.io/release-wiki/Release-Process-Walkthrough.html

Release managers are volunteers too. I'm just saying that mid-April will be the cutoff point for [release critical packages](https://nixos.github.io/release-wiki/Release-Critical-Packages.html) for the 22.05 release. The window will open back up in mid-may for breaking changes to unstable.

If changes aren't in a good state to merge, they can always take some more time. But, forcing merges of "scary, ecosystem wide changes" right before a small stabilization window isn't really satisfactory other people's mental health either.

> Lol. I'll just stop working in this. Thanks.

That's not my intended effect. The systemd bump for 20.09 was merged to master right before ZHF, and it cause a lot of issues with DE's, and getting the release in a usable state.

If we get this merged in 2 months, then that gives ~4 more weeks of time for edge case failures to be sorted out on unstable. Those weeks really help with release stabilization, especially if fixes need to go through staging cycles.

> @jonringer if someone is willing to work on this then could you give them access to your server im sure it would be of great help

My server is open to anyone with nixpkgs commit bits.
