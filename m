From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Fri, 25 Dec 2020 16:20:47 +0000
Message-ID: <106617.c751268275@nixpkgs.nixlore.dev>
In-Reply-To: <106617@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#issuecomment-751268275
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you rebase this on current master? The 84 release upgrade probably caused some conflicts.

Are there any upstream issues or do we know why we're running into this when it's working fine for other distros? Is our readelf any different from what they use?

This looks reasonable enough to me, otherwise. I know you're not officially maintaining firefox anymore @andir, but I would still like to know if you have any more concerns/objections besides the one you've brought up about firefox-unwrapped.
