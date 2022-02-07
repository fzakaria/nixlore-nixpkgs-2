From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: fix linux url and updater
Date: Mon, 07 Feb 2022 15:39:55 +0000
Message-ID: <158477.c1031607591@nixpkgs.nixlore.dev>
In-Reply-To: <158477@nixpkgs.nixlore.dev>
References: <158477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158477#issuecomment-1031607591
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Manually applied the url patch locally (to unbreak my system build, just ran into this 10 mins ago 😅 ), and can confirm the linux URL works.
> 
> Can't trivially verify the darwin hashes right this second though, sorry!

thanks for testing, I just made a forced push that made a fix on the x86_64 darwin, caused by the updater.sh pasting the same sha256 on both targets. It shouldn't have made any difference on x86_64 linux.
