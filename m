From: "pingiun" <pingiun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-telegram-bot: 13.5 -> 13.6
Date: Sat, 12 Jun 2021 15:14:53 +0000
Message-ID: <126258.r682332561@nixpkgs.nixlore.dev>
In-Reply-To: <126258@nixpkgs.nixlore.dev>
References: <126258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126258#pullrequestreview-682332561
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Could you move the update to cachetools to a different PR and add a line similar to `--replace 'APScheduler==3.6.3' 'APScheduler'` but for cachetools?

In my testing ptb works with this older version of cachetools. The upstream maintainers pin this dependency because they don't want to officially support any other versions.
