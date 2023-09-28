From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starship + undistract-me results in unusable shell
Date: Thu, 28 Sep 2023 09:44:14 +0000
Message-ID: <257720.c1738824411@nixpkgs.nixlore.dev>
In-Reply-To: <257720@nixpkgs.nixlore.dev>
References: <257720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257720#issuecomment-1738824411
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can't find any documentation about it actually doing desktop notifications.

Set `show_notifications = true` and it will show notifications for any command that took 45s or longer. I just tried and it works. `undistract-me` hasn't been updated for 3 years, if you're already using starship I see no reason to use it.

BTW, I just found [This PR](https://github.com/starship/starship/pull/5438) which mentions the same `STARSHIP_PREEXEC_READY: unbound variable` error.
