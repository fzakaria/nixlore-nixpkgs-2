From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: 8.2.1719 -> 8.2.3455
Date: Tue, 15 Feb 2022 03:19:30 +0000
Message-ID: <159735.c1039810277@nixpkgs.nixlore.dev>
In-Reply-To: <159735@nixpkgs.nixlore.dev>
References: <159735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159735#issuecomment-1039810277
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @leungbk I just can't reproduce this issue. I've tried with both macOS Terminal.app and with Kitty in case there was some terminal difference, and I tried using `nix-shell --pure` too in case the environment mattered. Both `vim` and `mvim` worked correctly every time.

Thanks, I wasn't aware that `--pure` actually did anything on macOS, but once I did that, the problem went away. Then I suppose the PR is ready for review.
