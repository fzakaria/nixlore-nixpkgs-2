From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sumneko-lua-language-server: 1.16.0 -> 1.20.2
Date: Sun, 18 Apr 2021 17:54:18 +0000
Message-ID: <119801.c822032054@nixpkgs.nixlore.dev>
In-Reply-To: <119801@nixpkgs.nixlore.dev>
References: <119801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119801#issuecomment-822032054
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, Sumneko version bumps are *not* always a simple merge, there have historically been large [regressions](https://github.com/sumneko/lua-language-server/issues/386) between versions, and the version number increases rather quickly (1.16 is not that old, and is fairly "stable"). I only had a window of 4 hours before this was merged to test, 3.5 of which I was asleep. 

Also the pre and post install hooks are not used in this case, so I'm not sure I agree with the bot.
