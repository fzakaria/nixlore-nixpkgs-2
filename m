From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tuxedo-keyboard build on kernel >= 6.4
Date: Sun, 02 Jul 2023 13:53:42 +0000
Message-ID: <240276.c1616671214@nixpkgs.nixlore.dev>
In-Reply-To: <240276@nixpkgs.nixlore.dev>
References: <240276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240276#issuecomment-1616671214
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @xaverdh Thanks for updating this! I've also stumbled over tuxedo-keyboard breaking on 6.4.
> 
> Can you update to the latest master version? It looks like there are some fixes already in there.

Well there are some new fixes, but nothing related to kernel compat, unless I am mistaken? https://github.com/tuxedocomputers/tuxedo-keyboard/commit/04112f65ec4099d43bca8c00acc61f3a2c0e185f should already have everything.
Or does one of the more recent commits fix another issue that you hit? In that case I can update it!
