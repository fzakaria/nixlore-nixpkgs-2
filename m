From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.enaml: add missing input
Date: Thu, 13 Apr 2023 09:23:43 +0000
Message-ID: <225972.c1506639145@nixpkgs.nixlore.dev>
In-Reply-To: <225972@nixpkgs.nixlore.dev>
References: <225972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225972#issuecomment-1506639145
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit reluctant to merge this while we can't properly test it, as enamlx and inkcut are in a broken state... I wonder if it'd be better to revert 75dcf915a22b01b026fae9a2fb3ed2fd7de2d96e first, then fix enamlx and inkcut, and only when that works again (or turns out to be necessary) update enaml?
